import argparse
import csv
import re
import subprocess
import sys
from collections import defaultdict
from dataclasses import dataclass, field
from decimal import ROUND_HALF_UP, Decimal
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


def export_query():
    roles = ' UNION ALL '.join(
        [f"SELECT 'N' AS `role`, 0 AS `offset`"]
        + [f"SELECT '{key}', {offset}" for key, (offset, *_) in DIFFICULTIES.items()]
        + [f"SELECT 'BF', {DIFFICULTIES['H'][0] + BLOODFORGED}"])
    columns = ', '.join(f'`item`.`{name}`' for name in FIELDS)
    karazhan = ', '.join(map(str, sorted(karazhan_entries())))
    return f"""
WITH `candidates` AS (
    SELECT `normal`.`entry` FROM `item_template` AS `heroic`
    JOIN `item_template` AS `normal` ON `normal`.`entry` + 300000 = `heroic`.`entry`
    WHERE `heroic`.`description` REGEXP '{RAID_TAGS}'
    UNION SELECT `entry` FROM `item_template` WHERE `entry` IN ({karazhan})
),
`normals` AS (
    SELECT DISTINCT `normal`.`entry` FROM `candidates`
    JOIN `item_template` AS `normal` ON `normal`.`entry` = `candidates`.`entry`
    JOIN `item_template` AS `heroic` ON `heroic`.`entry` = `normal`.`entry` + 300000 AND `heroic`.`name` = `normal`.`name`
    JOIN `item_template` AS `mythic` ON `mythic`.`entry` = `normal`.`entry` + 1300000 AND `mythic`.`name` = `normal`.`name`
    JOIN `item_template` AS `ascended` ON `ascended`.`entry` = `normal`.`entry` + 200000
        AND `ascended`.`name` = `normal`.`name`
    WHERE `normal`.`description` NOT REGEXP '^@(Heroic|Mythic|Ascended) '
        AND `normal`.`class` IN (2, 4) AND `normal`.`InventoryType` > 0
)
SELECT `roles`.`role`, `normals`.`entry` AS `normal`, `item`.`entry`, `item`.`name`, {columns}
FROM `normals` JOIN ({roles}) AS `roles`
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


if __name__ == '__main__':
    main(sys.argv[1:])
