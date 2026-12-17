import json
from pathlib import Path
import sqlite3
import sys


ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'apps/coa-world-content/professions'))
import build_wrath


data = json.loads(build_wrath.BASELINE.read_text())
build_wrath.validate(data)
sql = build_wrath.migration(data)
migration = ROOT / 'data/sql/updates/pending_db_world/rev_20261207_10_coa_wrath_professions.sql'
assert sql == migration.read_text()
assert build_wrath.header(data) == (ROOT / 'src/server/coa/CoAProfessionRescaleWrathData.h').read_text()

professions = ROOT / 'apps/coa-world-content/professions'
remaining = json.loads((professions / 'tbc_remaining_baseline.json').read_text())
jewelcrafting = json.loads((ROOT / 'apps/coa-tests/tbc_jewelcrafting_rescale/baseline.json').read_text())
tbc = {row['entry'] for row in remaining['equipment'] + remaining['item_gates']}
tbc |= {int(row['entry']) for row in jewelcrafting['items'] + jewelcrafting['recipe_books']}
wrath = {row['entry'] for row in data['equipment'] + data['item_gates']}
assert not wrath & tbc
assert data['band'] == [65, 70] and data['deployed_bands'] == []
assert data['proc_policy'] == data['on_use_policy'] == 'preserve'
assert not {row['pool'] for row in data['affixes']} & set(range(6250000, 6251000))
for row in data['equipment']:
    assert not {key for key in row['changes'] if key.startswith('spellid_')} - {
        f'spellid_{index}' for index in range(1, 6)
        if 101600 < int(row['before'].get(f'spellid_{index}', 0)) < 101800}

db = sqlite3.connect(':memory:')
columns = sorted({'RequiredLevel'} | {key for row in data['equipment'] for key in row['changes']})
db.execute('CREATE TABLE item_template (entry INTEGER PRIMARY KEY, ' + ', '.join(columns) + ')')
db.executescript('''
CREATE TABLE coa_profession_item_budget (
    entry INTEGER PRIMARY KEY, profession_id, expansion, original_item_level, item_level, pve_power, pvp_power);
CREATE TABLE item_enchantment_template (entry, ench, chance, PRIMARY KEY (entry, ench));
CREATE TABLE npc_trainer (ID, SpellID, ReqLevel, PRIMARY KEY (ID, SpellID));
CREATE TABLE trainer_spell (TrainerId, SpellId, ReqLevel, PRIMARY KEY (TrainerId, SpellId));
CREATE TABLE quest_template (ID INTEGER PRIMARY KEY, MinLevel);
''')
expected = {}
for row in data['equipment']:
    values = {key: float(value) for key, value in row['before'].items()}
    placeholders = ', '.join(['?'] * (len(values) + 1))
    db.execute(f'INSERT INTO item_template (entry, {", ".join(values)}) VALUES ({placeholders})',
               (row['entry'], *values.values()))
    expected[row['entry']] = row['changes']
for row in data['item_gates']:
    db.execute('INSERT INTO item_template (entry, RequiredLevel) VALUES (?, ?)', (row['entry'], row['required']))
    expected[row['entry']] = {'RequiredLevel': 60}
for table, rows in data['trainer_gates'].items():
    keys = ('ID', 'SpellID', 'ReqLevel') if table == 'npc_trainer' else ('TrainerId', 'SpellId', 'ReqLevel')
    db.executemany(f'INSERT INTO {table} VALUES (?, ?, ?)', ([int(row[key]) for key in keys] for row in rows))
db.executemany('INSERT INTO quest_template VALUES (?, ?)',
               [(int(row['ID']), int(row['MinLevel'])) for row in data['quest_gates']])
db.executemany('INSERT INTO quest_template VALUES (?, ?)', [(999990, 70)])
db.executemany('INSERT INTO item_template (entry, RequiredLevel) VALUES (?, ?)', [(24122, 60), (884036, 70)])
db.executemany('INSERT INTO item_enchantment_template VALUES (?, ?, ?)',
               [(build_wrath.AFFIX_POOLS.stop - 1, 1, 100.0), (build_wrath.AFFIX_POOLS.stop, 1, 100.0)])
db.commit()

replayable = sql.replace('START TRANSACTION;', 'BEGIN;')
db.executescript(replayable)
first = list(db.iterdump())
db.executescript(replayable)
assert first == list(db.iterdump())
for entry, fields in expected.items():
    current = db.execute(f'SELECT {", ".join(fields)} FROM item_template WHERE entry=?', (entry,)).fetchone()
    assert current == tuple(fields.values())
controls = db.execute('SELECT RequiredLevel FROM item_template WHERE entry IN (24122, 884036) ORDER BY entry')
assert controls.fetchall() == [(60,), (70,)]
assert db.execute('SELECT MinLevel FROM quest_template WHERE ID = 999990').fetchone() == (70,)
budgets = db.execute('SELECT COUNT(*), MIN(item_level), MAX(item_level), MIN(expansion), MAX(expansion) '
                     'FROM coa_profession_item_budget').fetchone()
assert budgets == (len(data['equipment']), *data['band'], 2, 2)
pools = {row[0] for row in db.execute('SELECT DISTINCT entry FROM item_enchantment_template')}
assert pools == {profile['pool'] for profile in data['affixes']} | {build_wrath.AFFIX_POOLS.stop}
assert db.execute('SELECT MAX(ReqLevel) FROM npc_trainer').fetchone() == (60,)
assert db.execute('SELECT MAX(ReqLevel) FROM trainer_spell').fetchone() == (60,)
assert db.execute("SELECT MAX(MinLevel) FROM quest_template WHERE ID <> 999990").fetchone() == (60,)
print(f'PASS: {len(expected)} Wrath item updates, {len(data["enchantment_gates"])} enchantment caps, '
      'trainer and quest caps, generated artifacts, TBC separation and SQL replay')

level_caps = (migration.parent / 'rev_1797514327391940582.sql').read_text()
with sqlite3.connect(':memory:') as caps:
    caps.execute('CREATE TABLE item_template (entry INTEGER PRIMARY KEY, RequiredLevel, RequiredSkill)')
    caps.executemany('INSERT INTO item_template VALUES (?, ?, ?)', [
        (41166, 70, 0), (42545, 70, 0), (37092, 80, 0), (41432, 70, 0), (35517, 70, 165),
        (37091, 55, 0), (45991, 60, 356), (22146, 70, 0), (40754, 70, 202)])
    for _ in range(2):
        caps.executescript(level_caps)
        assert caps.execute('SELECT * FROM item_template ORDER BY entry').fetchall() == [
            (22146, 70, 0), (35517, 60, 165), (37091, 55, 0), (37092, 60, 0), (40754, 70, 202),
            (41166, 60, 0), (41432, 60, 0), (42545, 60, 0), (45991, 60, 356)]
