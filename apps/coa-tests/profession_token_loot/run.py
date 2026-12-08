import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
RUNES = ROOT / 'data/sql/updates/pending_db_world/rev_20261128_00_coa_profession_runes.sql'
SOURCE = ROOT / 'src/server/coa/CoAProfessionToken.cpp'

LOOT = ROOT / 'data/sql/updates/pending_db_world/rev_20261128_00_coa_profession_rune_loot.sql'
USE = ROOT / 'data/sql/updates/pending_db_world/rev_20261128_01_coa_profession_rune_use.sql'
DOUBLE_DROP = ROOT / 'data/sql/updates/pending_db_world/rev_20261208_36_coa_raid_profession_rune_double_drop.sql'

EXPECTED = {
    'Rune of Molten Core': 65,
    'Rune of Molten Core (Heroic)': 68,
    'Rune of Molten Core (Mythic)': 72,
    'Rune of Molten Core (Ascended)': 75,
}


def main():
    rune_sql = RUNES.read_text(encoding='utf-8')
    inserted = {}
    columns_line = next(line for line in rune_sql.splitlines() if line.startswith('INSERT INTO `item_template`'))
    columns = [name.strip(' `') for name in re.search(r'\((.*)\)', columns_line).group(1).split(',')]
    values_text = rune_sql.split('VALUES', 1)[1].split('ON DUPLICATE KEY UPDATE', 1)[0]
    for row in re.findall(r'^\((.*?)\),?;?$', values_text.strip(), re.MULTILINE):
        cells = re.findall(r"'(?:''|[^'])*'|[^,]+", row)
        assert len(cells) == len(columns), (len(cells), len(columns))
        record = dict(zip(columns, [cell.strip() for cell in cells]))
        inserted[record['name'].strip("'")] = record

    assert list(inserted) == list(EXPECTED), inserted
    for name, level in EXPECTED.items():
        record = inserted[name]
        assert record['ItemLevel'] == str(level), record
        assert record['class'] == '12', record
        assert record['bonding'] == '1' and record['stackable'] == '1', record
        assert record['ScriptName'] == "'item_coa_profession_rune'", record
    assert len({record['entry'] for record in inserted.values()}) == 4

    source = SOURCE.read_text(encoding='utf-8')
    assert 'ClientSpellPatches::Instance().Register(RuneUseSpell)' in source
    assert 'ClientItemPatches::Instance().Register(rune.Entry)' in source
    assert 'constexpr std::uint32_t RuneUseSpell = 9978111;' in source

    use = USE.read_text(encoding='utf-8')
    assert "(9978111, 272, 8192, 16, 14, 31, 1, -1, 3, 26," in use
    assert re.search(r'SET `Flags` = 0, `spellid_1` = 9978111, `spelltrigger_1` = 0, `spellcharges_1` = 0', use)
    icons = {'7800165': '1519', '7800168': '18136', '7800172': '31816', '7800175': '44334'}
    for entry, display in icons.items():
        assert f'WHEN {entry} THEN {display}' in use, entry
        assert f'({entry}, 12, 0, -1, 7, {display}, 0, 0)' in use, entry
    assert {record['entry'] for record in inserted.values()} == set(icons)
    assert 'player->AddItem' not in source
    assert 'coa_profession_token_award' not in source
    assert 'MISCHOOK_ON_AFTER_LOOT_TEMPLATE_PROCESS' in source
    single_spawn = re.search(r'SingleSpawnRaids = \{\{(.*?)\}\};', source, re.S).group(1)
    assert set(re.findall(r'\{ (\d+), (7800\d{3}) \}', single_spawn)) == {
        ('531', '7800220'), ('533', '7800230'), ('532', '7800240')}

    loot = LOOT.read_text(encoding='utf-8')
    entries = (11502, 11982, 11988, 12018, 12056, 12057, 12098, 12118, 12259, 12264)
    expected_rows = {
        (entry + tier * 100000, 7800165 + (0 if tier == 0 else (3 if tier == 1 else 7 if tier == 2 else 10)))
        for entry in entries for tier in range(4)
    }
    rows = re.findall(r'^\s*\((\d+),\s*(7800\d{3}),\s*0,\s*100,\s*0,\s*1,\s*0,\s*1,\s*1,', loot, re.MULTILINE)
    if not rows:
        rows = re.findall(r'^\s*\((\d+),\s*(7800\d{3}),\s*0,\s*100,\s*0,\s*1,\s*0,\s*1,\s*1,', loot, re.MULTILINE)
    assert len(rows) == 40, rows
    assert {(int(entry), int(item)) for entry, item in rows} == expected_rows
    assert all(f'({entry + tier * 100000},' in loot for entry in (12018,) for tier in range(4))

    award_migration = ROOT / 'data/sql/updates/pending_db_characters/rev_20261128_00_coa_profession_token_award.sql'
    assert not award_migration.exists()
    deleted = set(re.findall(r'\((\d+), (7800\d{3})\)', loot.split('INSERT INTO', 1)[0]))
    assert {(int(entry), int(item)) for entry, item in deleted} == expected_rows

    double_drop = DOUBLE_DROP.read_text(encoding='utf-8')
    rune_entries = set(re.findall(r'\{ (7800\d{3}), \d+ \}', source))
    assert len(rune_entries) == 20, rune_entries
    for table in ('creature_loot_template', 'gameobject_loot_template'):
        statement = re.search(rf'UPDATE `{table}` SET `MinCount` = 2, `MaxCount` = 2\s+WHERE (.*?);', double_drop, re.S)
        assert statement, table
        assert set(re.findall(r'7800\d{3}', statement.group(1))) == rune_entries, table

    print('PASS: 4 rune levels, 40 guaranteed shared boss-loot rows including Majordomo and Shazzrah, '
          'two runes per raid boss')


if __name__ == '__main__':
    main()
