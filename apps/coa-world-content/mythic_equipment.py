from decimal import Decimal
from itertools import islice
from pathlib import Path

WORLD = Path(__file__).resolve().parents[2] / 'data/sql/updates/pending_db_world'
SOURCES = {
    'rev_20261123_69_coa_tbc_all16_keystone_equipment.sql': 453,
    'rev_20261208_19_wotlk_keystone_equipment.sql': 357,
}
OUTPUT = WORLD / 'rev_20261214_01_mythic_equipment_progression.sql'
COLUMNS = ['armor', 'block', 'dmg_min1', 'dmg_max1', *(f'stat_value{i}' for i in range(1, 9)),
           'fire_res', 'nature_res', 'frost_res', 'shadow_res', 'arcane_res']


def families():
    for filename, count in SOURCES.items():
        with (WORLD / filename).open() as source:
            header = next(line for line in source if line.startswith('INSERT INTO '))
            names = header.split('(', 1)[1].split(')')[0].replace('`', '').split(', ')
            indices = [names.index(name) for name in COLUMNS]
            for _ in range(count):
                rows = []
                for rank in range(1, 41):
                    line = next(line for line in source if line.startswith('('))
                    fields = line.strip().rstrip(',;')[1:-1].split(',')
                    entry = int(fields[names.index('target')])
                    if int(fields[names.index('depth')]) != rank or (rows and entry != rows[-1][0] + 1):
                        raise ValueError(f'Broken ladder at {entry}')
                    rows.append((entry, tuple(Decimal(fields[i]) for i in indices)))
                yield rows


def smooth(values):
    anchors = []
    for rank, value in enumerate(values):
        if anchors:
            value = max(value, anchors[-1][1])
        while len(anchors) >= 2:
            a, low = anchors[-2]
            b, high = anchors[-1]
            if (high - low) * (rank - b) > (value - high) * (b - a):
                break
            anchors.pop()
        anchors.append((rank, value))
    yield values[0]
    for (a, low), (b, high) in zip(anchors, anchors[1:]):
        for step in range(1, b - a + 1):
            yield low + (high - low) * step / (b - a)


def progression(name, values):
    if name in ('armor', 'block', 'dmg_min1', 'dmg_max1'):
        precision = Decimal('0.001' if name.startswith('dmg') else '1')
        return [value.quantize(precision) for value in smooth(values)]
    gain = values[-1] - values[0]
    return [max(value, values[0] + round(gain * rank / 39)) for rank, value in enumerate(values)]


def changes():
    for rows in families():
        columns = zip(*(values for _, values in rows))
        curves = [progression(name, values) for name, values in zip(COLUMNS, columns, strict=True)]
        for (entry, original), updated in zip(rows, zip(*curves), strict=True):
            if original != updated:
                yield '(' + ', '.join(map(str, (entry, *updated))) + ')'


def migration():
    table = '`_coa_mythic_progression`'
    yield f'CREATE TEMPORARY TABLE {table} ('
    yield '    `entry` INT UNSIGNED PRIMARY KEY,'
    for name in COLUMNS:
        dtype = 'DECIMAL(12,3)' if name.startswith('dmg') else 'INT'
        yield f'    `{name}` {dtype} NOT NULL' + (',' if name != COLUMNS[-1] else '')
    yield ') ENGINE=InnoDB;'
    rows = changes()
    while batch := list(islice(rows, 500)):
        yield ''
        yield f'DELETE FROM {table};'
        yield f'INSERT INTO {table} VALUES'
        yield ',\n'.join(batch) + ';'
        yield 'UPDATE `item_template` AS `i`'
        yield f'INNER JOIN {table} AS `p` ON `p`.`entry` = `i`.`entry`'
        yield 'SET ' + ',\n    '.join(f'`i`.`{name}` = `p`.`{name}`' for name in COLUMNS) + ';'
    yield ''
    yield f'DROP TEMPORARY TABLE {table};'


if __name__ == '__main__':
    OUTPUT.write_text('\n'.join(migration()) + '\n')
