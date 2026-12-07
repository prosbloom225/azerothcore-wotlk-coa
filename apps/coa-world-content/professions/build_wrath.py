import argparse
from fractions import Fraction
import json
from pathlib import Path
import textwrap

from build import mapped, rows_sql
from build_remaining import update


BASELINE = Path(__file__).with_name('wrath_baseline.json')
AFFIX_POOLS = range(6260000, 6261000)
SKILLS = (129, 164, 165, 171, 185, 197, 202, 333, 755)
EXPANSION = 2


def validate(data):
    rows = data['equipment']
    low, high = data['band']
    minimum, maximum = data['anchors']
    entries = {row['entry'] for row in rows}
    assert len(entries) == len(rows)
    assert not entries & {row['entry'] for row in data['item_gates']}
    assert len({row['entry'] for row in data['item_gates']}) == len(data['item_gates'])
    assert set(data['utility']) <= entries
    anchored = [row['level'] for row in rows if row['entry'] not in data['utility']]
    assert [min(anchored), max(anchored)] == data['anchors']
    pools = {profile['pool']: profile for profile in data['affixes']}
    assert len(pools) == len(data['affixes'])
    for row in rows:
        assert row['skill'] in SKILLS and row['recipes']
        expected = low if row['entry'] in data['utility'] else mapped(row['level'], minimum, maximum, low, high)
        assert row['target'] == expected <= row['level']
        assert row['changes']['ItemLevel'] == row['target']
        assert int(row['changes'].get('RequiredLevel', 0)) <= 60
        assert row['pool'] in pools or not row['pool']
    for profile in pools.values():
        assert profile['pool'] in AFFIX_POOLS
        chances = {entry: Fraction(chance) for entry, chance in profile['chances']}
        assert chances and all(chance > 0 for chance in chances.values())
        assert all(source not in chances and target in chances for source, target in profile['mapping'])
    assert all(row['required'] > 60 for row in data['item_gates'] + data['enchantment_gates'])
    assert len({row['enchantment'] for row in data['enchantment_gates']}) == len(data['enchantment_gates'])


def migration(data):
    text = 'START TRANSACTION;\n\n'
    equipment = data['equipment']
    entries = textwrap.fill(', '.join(str(row['entry']) for row in equipment), width=110,
                            initial_indent='    ', subsequent_indent='    ')
    text += f'DELETE FROM `coa_profession_item_budget` WHERE `entry` IN (\n{entries}\n);\n'
    text += rows_sql('coa_profession_item_budget',
                     ['entry', 'profession_id', 'expansion', 'original_item_level', 'item_level', 'pve_power',
                      'pvp_power'],
                     [(row['entry'], row['skill'], EXPANSION, row['level'], row['target'], row['pve'], row['pvp'])
                      for row in equipment]) + '\n'
    text += (f'DELETE FROM `item_enchantment_template` WHERE `entry` BETWEEN {AFFIX_POOLS.start} AND '
             f'{AFFIX_POOLS.stop - 1};\n' +
             rows_sql('item_enchantment_template', ['entry', 'ench', 'chance'],
                      [(profile['pool'], entry, float(Fraction(chance))) for profile in data['affixes']
                       for entry, chance in profile['chances']]) + '\n')
    for row in equipment:
        text += update('item_template', row['changes'], {'entry': row['entry']})
    for row in data['item_gates']:
        text += update('item_template', {'RequiredLevel': 60}, {'entry': row['entry'], 'RequiredLevel': row['required']})
    for table, rows in data['trainer_gates'].items():
        key_names = ('ID', 'SpellID') if table == 'npc_trainer' else ('TrainerId', 'SpellId')
        for row in rows:
            text += update(table, {'ReqLevel': 60}, {key: int(row[key]) for key in (*key_names, 'ReqLevel')})
    for row in data['quest_gates']:
        text += update('quest_template', {'MinLevel': 60}, {'ID': int(row['ID']), 'MinLevel': int(row['MinLevel'])})
    return text + 'COMMIT;\n'


def header(data):
    budgets = [(row['entry'], row['target'], row['pve'], row['pvp'], row['pool']) for row in data['equipment']]
    properties = [(profile['pool'], source, target) for profile in data['affixes']
                  for source, target in profile['mapping']]
    refresh = sorted(row['entry'] for row in data['equipment'] + data['item_gates'])
    enchantments = sorted(row['enchantment'] for row in data['enchantment_gates'])

    def array(kind, name, rows):
        values = ',\n'.join('    { ' + ', '.join(map(str, row)) + ' }' for row in rows)
        return f'inline constexpr std::array<{kind}, {len(rows)}> {name} = {{{{\n{values}\n}}}};\n\n'

    def flat(name, values):
        lines = ',\n'.join('    ' + ', '.join(map(str, values[start:start + 12]))
                           for start in range(0, len(values), 12))
        return f'inline constexpr std::array<std::uint32_t, {len(values)}> {name} = {{\n{lines}\n}};\n'

    return ('/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */\n'
            '#ifndef COA_PROFESSION_RESCALE_WRATH_DATA_H\n#define COA_PROFESSION_RESCALE_WRATH_DATA_H\n\n'
            '#include "CoAProfessionRescaleData.h"\n\n'
            'namespace ProfessionRescale::Wrath\n{\n' +
            array('Budget', 'Budgets', budgets) + array('Property', 'Properties', properties) +
            flat('RefreshEntries', refresh) + '\n' + flat('EnchantmentRequirements', enchantments) +
            '}\n\n#endif\n')


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    data = json.loads(BASELINE.read_text())
    validate(data)
    args.output.mkdir(parents=True, exist_ok=True)
    (args.output / 'migration.sql').write_text(migration(data))
    (args.output / 'CoAProfessionRescaleWrathData.h').write_text(header(data))


if __name__ == '__main__':
    main()
