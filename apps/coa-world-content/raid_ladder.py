import argparse
import csv
import re
import subprocess
import sys
from collections import defaultdict
from dataclasses import dataclass, field
from decimal import ROUND_HALF_UP, Decimal
from itertools import islice
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
BASELINE = Path(__file__).resolve().parent / 'raid_ladder_baseline.tsv'
STAT_SLOTS = range(1, 11)
RESISTANCES = ['holy_res', 'fire_res', 'nature_res', 'frost_res', 'shadow_res', 'arcane_res']
PHYSICAL = ['armor', 'block', 'dmg_min1', 'dmg_max1', 'dmg_min2', 'dmg_max2']
FIELDS = ['ItemLevel', *(f'stat_type{slot}' for slot in STAT_SLOTS), *(f'stat_value{slot}' for slot in STAT_SLOTS),
          *PHYSICAL, *RESISTANCES]
DIFFICULTIES = {
    'H': (300000, 5, Decimal('1.10'), Decimal('1.08'), Decimal('1.06')),
    'M': (1300000, 9, Decimal('1.19'), Decimal('1.16'), Decimal('1.12')),
    'A': (200000, 14, Decimal('1.31'), Decimal('1.24'), Decimal('1.19')),
}
BLOODFORGED = 6000000
SCHEMES = {
    'raid': {key: offset for key, (offset, *_) in DIFFICULTIES.items()},
    'naxx': {'H': 100000, 'M': 200000, 'A': 300000},
}
NAXXRAMAS_NATIVE_RANGE = (8000000, 8099999)
OUTPUT = ROOT / 'data/sql/updates/pending_db_world/rev_20261214_10_coa_raid_difficulty_ladder.sql'
EVIDENCE = ROOT / '.agents/skills/coa-raid-rescaling/references/evidence/raid-difficulty-ladder-before-after.tsv'
UPDATED = [name for name in FIELDS if not name.startswith('stat_type')]
RAID_TAGS = "^@Heroic (Zul.Gurub|Molten Core|Onyxia|Blackwing Lair|Ruins of Ahn.Qiraj|Temple of Ahn.Qiraj|Naxxramas)@"
KARAZHAN_BUDGETS = ('rev_20261120_03_karazhan_prince_weapon_budgets.sql',
                    'rev_20261120_04_karazhan_equipment_budgets.sql')


@dataclass
class Family:
    normal: dict
    copies: dict = field(default_factory=dict)
    bloodforged: dict | None = None


def whole(value):
    return Decimal(value).quantize(Decimal(1), ROUND_HALF_UP)


def rescale(normal, copy, difficulty):
    _, step, stat_multiplier, old_multiplier, physical_multiplier = DIFFICULTIES[difficulty]
    result = dict(copy)
    result['ItemLevel'] = max(Decimal(copy['ItemLevel']), Decimal(normal['ItemLevel']) + step)
    budgets = defaultdict(Decimal)
    for slot in STAT_SLOTS:
        if normal[f'stat_value{slot}']:
            budgets[normal[f'stat_type{slot}']] += Decimal(normal[f'stat_value{slot}'])
    for slot in STAT_SLOTS:
        current = Decimal(copy[f'stat_value{slot}'])
        if not current:
            continue
        kind = copy[f'stat_type{slot}']
        if kind in budgets:
            rule = whole(budgets[kind] * stat_multiplier)
        else:
            rule = whole(current * stat_multiplier / old_multiplier)
        result[f'stat_value{slot}'] = max(rule, current)
    for name in RESISTANCES:
        result[name] = max(whole(Decimal(normal[name]) * stat_multiplier), Decimal(copy[name]))
    for name in PHYSICAL:
        result[name] = max(whole(Decimal(normal[name]) * physical_multiplier), Decimal(copy[name]))
    return result


def parse(record):
    row = {'entry': int(record['entry']), 'name': record['name']}
    for name in FIELDS:
        value = Decimal(record[name])
        row[name] = int(value) if name == 'ItemLevel' or name.startswith('stat_') else value
    return row


def families(path=BASELINE):
    grouped = {}
    with path.open(newline='') as source:
        for record in csv.DictReader(source, delimiter='\t'):
            normal = int(record['normal'])
            row = parse(record)
            role = record['role']
            if role == 'N':
                grouped[normal] = Family(row)
            elif role == 'BF':
                grouped[normal].bloodforged = row
            else:
                grouped[normal].copies[role] = row
    return list(grouped.values())


def karazhan_entries():
    entries = set()
    for name in KARAZHAN_BUDGETS:
        text = (ROOT / 'data/sql/updates/pending_db_world' / name).read_text()
        entries.update(int(match) for match in re.findall(r'^\((\d+),', text, re.M))
    return entries


def mirrors(bloodforged, heroic):
    return bool(bloodforged) and all(bloodforged[name] == heroic[name] for name in ('ItemLevel', 'stat_value1'))


def changes():
    for family in families():
        for key in DIFFICULTIES:
            before = family.copies[key]
            after = rescale(family.normal, before, key)
            if after != before:
                yield before, after
            if key == 'H' and mirrors(family.bloodforged, before):
                mirrored = dict(family.bloodforged, **{name: after[name] for name in UPDATED
                                                       if family.bloodforged[name] == before[name]})
                if mirrored != family.bloodforged:
                    yield family.bloodforged, mirrored


def unmirrored():
    for family in families():
        if family.bloodforged and not mirrors(family.bloodforged, family.copies['H']):
            yield family.bloodforged


def literal(value):
    value = Decimal(value)
    return str(int(value)) if value == value.to_integral_value() else format(value.normalize(), 'f')


def migration():
    table = '`_coa_raid_difficulty_ladder`'
    yield '-- Heroic/Mythic/Ascended raid item copies: Normal +5/+9/+14 item levels, stats x1.10/1.19/1.31,'
    yield '-- armor, block and weapon damage x1.06/1.12/1.19; no value decreases. Generated by'
    yield '-- apps/coa-world-content/raid_ladder.py from raid_ladder_baseline.tsv.'
    yield f'CREATE TEMPORARY TABLE {table} ('
    yield '    `entry` INT UNSIGNED PRIMARY KEY,'
    for name in UPDATED:
        dtype = 'DECIMAL(16,6)' if name.startswith('dmg') else 'INT'
        yield f'    `{name}` {dtype} NOT NULL' + (',' if name != UPDATED[-1] else '')
    yield ') ENGINE=InnoDB;'
    yield ''
    yield 'START TRANSACTION;'
    rows = (f"({after['entry']}, " + ', '.join(literal(after[name]) for name in UPDATED) + ')' for _, after in changes())
    while batch := list(islice(rows, 500)):
        yield ''
        yield f'DELETE FROM {table};'
        yield f'INSERT INTO {table} VALUES'
        yield ',\n'.join(batch) + ';'
        yield 'UPDATE `item_template` AS `i`'
        yield f'INNER JOIN {table} AS `p` ON `p`.`entry` = `i`.`entry`'
        yield 'SET ' + ',\n    '.join(f'`i`.`{name}` = `p`.`{name}`' for name in UPDATED) + ';'
    yield ''
    yield 'COMMIT;'
    yield ''
    yield f'DROP TEMPORARY TABLE {table};'


def evidence():
    yield '\t'.join(['entry', 'name', 'field', 'before', 'after'])
    for before, after in changes():
        for name in UPDATED:
            if after[name] != before[name]:
                yield '\t'.join([str(before['entry']), before['name'], name, literal(before[name]), literal(after[name])])
    for row in unmirrored():
        yield '\t'.join([str(row['entry']), row['name'], 'unchanged', 'Bloodforged copy differs from its Heroic copy', ''])


def family_select(scheme, offsets, source):
    heroic, mythic, ascended = (offsets[key] for key in 'HMA')
    return f"""    SELECT DISTINCT `normal`.`entry`, '{scheme}' AS `scheme` FROM {source}
    JOIN `item_template` AS `heroic` ON `heroic`.`entry` = `normal`.`entry` + {heroic} AND `heroic`.`name` = `normal`.`name`
    JOIN `item_template` AS `mythic` ON `mythic`.`entry` = `normal`.`entry` + {mythic} AND `mythic`.`name` = `normal`.`name`
    JOIN `item_template` AS `ascended` ON `ascended`.`entry` = `normal`.`entry` + {ascended}
        AND `ascended`.`name` = `normal`.`name`
    WHERE `normal`.`description` NOT REGEXP '^@(Heroic|Mythic|Ascended) '
        AND `normal`.`class` IN (2, 4) AND `normal`.`InventoryType` > 0"""


def export_query():
    raid = {key: offset for key, (offset, *_) in DIFFICULTIES.items()}
    roles = ' UNION ALL '.join(
        [f"SELECT '{scheme}' AS `scheme`, 'N' AS `role`, 0 AS `offset`" for scheme in SCHEMES]
        + [f"SELECT '{scheme}', '{key}', {offset}" for scheme, offsets in SCHEMES.items()
           for key, offset in offsets.items()]
        + [f"SELECT 'raid', 'BF', {raid['H'] + BLOODFORGED}"])
    columns = ', '.join(f'`item`.`{name}`' for name in FIELDS)
    karazhan = ', '.join(map(str, sorted(karazhan_entries())))
    low, high = NAXXRAMAS_NATIVE_RANGE
    raid_source = f"""(
        SELECT `normal`.`entry` FROM `item_template` AS `tagged`
        JOIN `item_template` AS `normal` ON `normal`.`entry` + {raid['H']} = `tagged`.`entry`
        WHERE `tagged`.`description` REGEXP '{RAID_TAGS}'
        UNION SELECT `entry` FROM `item_template` WHERE `entry` IN ({karazhan})
    ) AS `candidates`
    JOIN `item_template` AS `normal` ON `normal`.`entry` = `candidates`.`entry`"""
    native_source = f"`item_template` AS `normal`"
    native = family_select('naxx', SCHEMES['naxx'], native_source).replace(
        "    WHERE ", f"    WHERE `normal`.`entry` BETWEEN {low} AND {high} AND ", 1)
    return f"""
WITH `normals` AS (
{family_select('raid', raid, raid_source)}
    UNION
{native}
)
SELECT `roles`.`role`, `normals`.`entry` AS `normal`, `item`.`entry`, `item`.`name`, {columns}
FROM `normals` JOIN ({roles}) AS `roles` ON `roles`.`scheme` = `normals`.`scheme`
JOIN `item_template` AS `item` ON `item`.`entry` = `normals`.`entry` + `roles`.`offset`
WHERE `roles`.`role` <> 'BF' OR `item`.`name` LIKE 'Bloodforged %'
ORDER BY `normals`.`entry`, FIELD(`roles`.`role`, 'N', 'H', 'M', 'A', 'BF')
"""


def export(defaults_file):
    result = subprocess.run(['mysql', f'--defaults-file={defaults_file}', 'acore_world', '-B', '-e', export_query()],
                            check=True, capture_output=True, text=True)
    BASELINE.write_text(result.stdout)


def main(arguments):
    parser = argparse.ArgumentParser()
    commands = parser.add_subparsers(dest='command')
    exporter = commands.add_parser('export')
    exporter.add_argument('--defaults-file', required=True)
    options = parser.parse_args(arguments)
    if options.command == 'export':
        export(options.defaults_file)
    else:
        OUTPUT.write_text('\n'.join(migration()) + '\n')
        EVIDENCE.write_text('\n'.join(evidence()) + '\n')


if __name__ == '__main__':
    main(sys.argv[1:])
