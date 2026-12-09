import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
MIGRATION = ROOT / 'data/sql/updates/pending_db_world/rev_20261209_00_coa_reputation_gear_ladder.sql'
RUNGS = {62, 63, 64}
VANILLA_FACTIONS = {529, 576, 749, 910, 1601}
SAMPLES = {29123: 64, 30368: 63, 50375: 64, 29287: 64, 44187: 63, 25823: 63}
OVERSEERS_BADGE = 32694
ZONE_SCALING = ROOT / 'src/server/coa/CoAZoneScaling.cpp'
ENCHANTMENTS = {3806, 3807, 3808, 3809, 3810, 3811, 3812, 3813, 3814, 3815, 3816, 3817, 3818, 3819, 3820, 3842, 3875,
                3876}
ENCHANTING_ITEMS = {44129, 44130, 44131, 44132, 44133, 44134, 44135, 44136, 44137, 44138, 44139, 44140, 44141, 44149,
                    44150, 44152, 44159, 44701, 44702, 50335, 50336, 50337, 50338, 50367, 50368, 50369, 50370}


def entries(text):
    return [int(value) for value in re.findall(r'\d+', text)]


def main():
    sql = MIGRATION.read_text(encoding='utf-8')
    body = sql.split('START TRANSACTION;', 1)[1]
    assert body.rstrip().endswith('COMMIT;')

    registry_values = re.search(r'INSERT INTO `coa_reputation_item_budget`.*?VALUES\n(.*?);', body, re.S).group(1)
    registry = {}
    for entry, faction, original, level, pve, _ in re.findall(
            r'^\((\d+), (\d+), (\d+), (\d+), (\d+), (\d+)\)', registry_values, re.M):
        registry[int(entry)] = dict(faction=int(faction), original=int(original), level=int(level), pve=int(pve))
    deleted = entries(re.search(r'DELETE FROM `coa_reputation_item_budget` WHERE `entry` IN \((.*?)\);', body,
                                re.S).group(1))
    assert set(deleted) == set(registry)
    assert len(registry) == 404, len(registry)
    assert all(row['level'] in RUNGS and row['original'] >= 60 for row in registry.values())
    assert all(entry < 60000 for entry in registry)
    factions = {row['faction'] for row in registry.values()}
    assert not factions & VANILLA_FACTIONS
    assert {967, 1156} <= factions

    updates = {}
    for fields, entry in re.findall(r'UPDATE `item_template`\nSET (.*?)\nWHERE `entry` = (\d+);', body, re.S):
        values = dict(re.findall(r'`(\w+)`\s+=\s+(-?[\d.]+)', fields))
        updates[int(entry)] = values
    assert set(updates) == set(registry)
    for entry, values in updates.items():
        assert int(values['ItemLevel']) == registry[entry]['level'], entry
        assert values['RequiredLevel'] == '60', entry
        assert '1016%02d' % registry[entry]['pve'] in {values[k] for k in values if k.startswith('spellid_')}, entry
    for entry, level in SAMPLES.items():
        assert registry[entry]['level'] == level, entry

    moved = entries(re.search(r'DELETE FROM `coa_zone_item_budget` WHERE `entry` IN \((.*?)\);', body, re.S).group(1))
    assert len(moved) == 139 and set(moved) <= set(registry)

    gates = entries(re.search(r'UPDATE `item_template` SET `RequiredLevel` = 60\nWHERE `RequiredLevel` > 60 AND '
                              r'`entry` IN \((.*?)\);', body, re.S).group(1))
    assert len(gates) == 38 and not set(gates) & set(registry)
    assert ENCHANTING_ITEMS <= set(gates)
    source = ZONE_SCALING.read_text(encoding='utf-8')
    capped = re.search(r'ReputationEnchantments = \{(.*?)\};', source, re.S)
    assert capped and set(entries(capped.group(1))) == ENCHANTMENTS
    assert 'CapReputationEnchantments()' in source.split('void ZoneScaling::Load()', 1)[1].split('\n}\n', 1)[0]

    assert re.search(r'DELETE FROM `coa_zone_property_mapping` WHERE `zone_id` = 3520 AND `entry` = 32694;', body)
    assert len(re.findall(r'^\(3520, 32694, \d+, \d+\)', body, re.M)) == 683
    assert f'UPDATE `item_template` SET `RandomProperty` = 60{OVERSEERS_BADGE} WHERE `entry` = {OVERSEERS_BADGE};' \
        in body
    assert registry[OVERSEERS_BADGE]['level'] == 62
    print('PASS: reputation gear ladder 62/63/64, registry, zone ownership move, level-60 gates and enchantments')


if __name__ == '__main__':
    main()
