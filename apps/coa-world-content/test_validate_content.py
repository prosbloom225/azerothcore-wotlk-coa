import sys
from pathlib import Path


sys.path.insert(0, str(Path(__file__).resolve().parent))
import validate_content
import mythic_equipment
import raid_ladder


def test_mythic_equipment_progression():
    assert mythic_equipment.OUTPUT.read_text() == '\n'.join(mythic_equipment.migration()) + '\n'
    entries = set()
    for rows in mythic_equipment.families():
        columns = zip(*(values for _, values in rows))
        for name, original in zip(mythic_equipment.COLUMNS, columns, strict=True):
            updated = mythic_equipment.progression(name, original)
            assert updated[0] == original[0] and updated[-1] == max(original), (rows[0][0], name)
            assert updated == sorted(updated), (rows[0][0], name)
            assert all(new >= old for new, old in zip(updated, original, strict=True)), (rows[0][0], name)
        entries.update(entry for entry, _ in rows)
    assert len(entries) == 32400


def ladder_row(entry, level, stats=None, **fields):
    row = {'entry': entry, 'name': 'Item', **{field: 0 for field in raid_ladder.FIELDS}, 'ItemLevel': level}
    for slot, (kind, value) in enumerate((stats or {}).items(), start=1):
        row[f'stat_type{slot}'] = kind
        row[f'stat_value{slot}'] = value
    row.update(fields)
    return row


def ladder_stat(row, kind):
    return next(row[f'stat_value{slot}'] for slot in range(1, 11) if row[f'stat_type{slot}'] == kind)


def ladder_copies(normal, current=None):
    return {key: raid_ladder.rescale(normal, current or dict(normal, entry=normal['entry'] + offset), key)
            for key, (offset, *_) in raid_ladder.DIFFICULTIES.items()}


def test_raid_ladder_levels_and_stats():
    copies = ladder_copies(ladder_row(16857, 65, {4: 15, 7: 6}, armor=287, dmg_max1=100))
    assert [copies[key]['ItemLevel'] for key in 'HMA'] == [70, 74, 79]
    assert [ladder_stat(copies[key], 4) for key in 'HMA'] == [17, 18, 20]
    assert [copies[key]['armor'] for key in 'HMA'] == [304, 321, 342]
    assert copies['A']['dmg_max1'] == 119


def test_raid_ladder_never_lowers():
    normal = ladder_row(1, 65, {4: 15}, armor=100)
    copy = raid_ladder.rescale(normal, ladder_row(200001, 81, {4: 25}, armor=130), 'A')
    assert (copy['ItemLevel'], ladder_stat(copy, 4), copy['armor']) == (81, 25, 130)


def test_raid_ladder_matches_stats_by_type():
    normal = ladder_row(1, 65, {4: 15})
    copy = raid_ladder.rescale(normal, ladder_row(200001, 75, {31: 10, 4: 19}), 'A')
    assert [(copy[f'stat_type{slot}'], copy[f'stat_value{slot}']) for slot in (1, 2)] == [(31, 11), (4, 20)]


def test_raid_ladder_negative_stat():
    normal = ladder_row(1, 65, {3: -10})
    assert ladder_stat(raid_ladder.rescale(normal, ladder_row(200001, 75, {3: -12}), 'A'), 3) == -12
    assert ladder_stat(raid_ladder.rescale(normal, ladder_row(200001, 75, {3: -14}), 'A'), 3) == -13


def test_raid_ladder_baseline_families():
    families = list(raid_ladder.families())
    entries = {family.normal['entry'] for family in families}
    assert {16857, 28453, 29011, 8039139} <= entries
    assert all(set(family.copies) == {'H', 'M', 'A'} for family in families)
    assert all(copy['name'] == family.normal['name'] for family in families for copy in family.copies.values())


def test_raid_ladder_migration_current():
    assert raid_ladder.OUTPUT.read_text() == '\n'.join(raid_ladder.migration()) + '\n'


def test_raid_ladder_changes_never_lower():
    changes = list(raid_ladder.changes())
    assert changes
    for before, after in changes:
        for name in raid_ladder.FIELDS:
            if not name.startswith('stat_type'):
                assert after[name] >= before[name], (before['entry'], name)
            else:
                assert after[name] == before[name], (before['entry'], name)


def test_raid_ladder_levels_ascend():
    updated = {after['entry']: after for _, after in raid_ladder.changes()}
    for family in raid_ladder.families():
        levels = [family.normal['ItemLevel']] + [updated.get(family.copies[key]['entry'], family.copies[key])['ItemLevel']
                                                for key in 'HMA']
        assert levels == sorted(set(levels)), (family.normal['entry'], levels)


def test_duplicate_spawns_flags_co_located_pair():
    rows = [[1, 0, 10, '-100.0', '200.0', '50.0'], [1, 0, 11, '-100.2', '200.1', '50.4']]
    findings, crowded = validate_content.duplicate_spawns(rows, set())
    assert findings == [[1, 10, 11]], findings
    assert crowded == 0


def test_duplicate_spawns_ignores_separated_pair():
    rows = [[1, 0, 10, '-100.0', '200.0', '50.0'], [1, 0, 11, '-104.0', '200.0', '50.0']]
    findings, _ = validate_content.duplicate_spawns(rows, set())
    assert findings == [], findings


def test_duplicate_spawns_ignores_other_map_and_entry():
    rows = [[1, 0, 10, '0.0', '0.0', '0.0'], [1, 1, 11, '0.0', '0.0', '0.0'],
            [2, 0, 12, '0.0', '0.0', '0.0']]
    findings, _ = validate_content.duplicate_spawns(rows, set())
    assert findings == [], findings


def test_duplicate_spawns_skips_pooled_guids():
    rows = [[1, 0, 10, '0.0', '0.0', '0.0'], [1, 0, 11, '0.0', '0.0', '0.0']]
    findings, _ = validate_content.duplicate_spawns(rows, {11})
    assert findings == [], findings


def test_duplicate_spawns_reports_crowded_entries():
    rows = [[1, 0, guid, '0.0', '0.0', '0.0'] for guid in range(validate_content.CROWD_LIMIT + 2)]
    findings, crowded = validate_content.duplicate_spawns(rows, set())
    assert findings == []
    assert crowded == 1


def test_unobtainable_items_accepts_loot_and_vendor():
    datasets = {'obtainable_items': [[55]], 'required_items': [[7, 55]], 'self_supplied_items': []}
    assert validate_content.unobtainable_items(datasets) == []


def test_unobtainable_items_accepts_quest_supplied_item():
    datasets = {'obtainable_items': [], 'required_items': [[7, 55]], 'self_supplied_items': [[7, 55]]}
    assert validate_content.unobtainable_items(datasets) == []


def test_unobtainable_items_rejects_item_supplied_by_another_quest():
    datasets = {'obtainable_items': [], 'required_items': [[7, 55]], 'self_supplied_items': [[8, 55]]}
    assert validate_content.unobtainable_items(datasets) == [[7, 55]]


def test_unobtainable_items_reports_missing_item():
    datasets = {'obtainable_items': [[1]], 'required_items': [[7, 55]], 'self_supplied_items': []}
    assert validate_content.unobtainable_items(datasets) == [[7, 55]]


def test_collect_scopes_to_requested_quests():
    outcomes = {'demo': [['7', '55'], ['9', '66']]}
    report, findings = validate_content.collect({'demo': 0}, outcomes, {7})
    assert report['demo']['findings'] == 1
    assert findings == {'demo:7|55'}


def test_collect_keeps_unscoped_checks_whole():
    outcomes = {'demo': [['7', '55'], ['9', '66']]}
    report, _ = validate_content.collect({'demo': None}, outcomes, {7})
    assert report['demo']['findings'] == 2


def test_sql_checks_cover_every_relation_table():
    names = set(validate_content.sql_checks())
    for entity in ('creature', 'gameobject'):
        for role in ('starter', 'ender'):
            assert f'{entity}-{role}-unspawned' in names
    assert 'quest-unreachable' in names


def main():
    failures = 0
    for name, test in sorted(globals().items()):
        if not name.startswith('test_') or not callable(test):
            continue
        try:
            test()
        except AssertionError as error:
            failures += 1
            print(f'FAIL {name}: {error}')
        else:
            print(f'PASS {name}')
    print('FAILED' if failures else 'OK')
    return 1 if failures else 0


if __name__ == '__main__':
    sys.exit(main())
