import os
from pathlib import Path
import re
import shutil
import sqlite3
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
MODULE_SRC = ROOT / 'modules/mod-coa-raid-difficulty/src'
PENDING = ROOT / 'data/sql/updates/pending_db_world'
ITEM_COUNT_SQL = PENDING / 'rev_20261001_70_molten_core_item_pool.sql'
FIVE_PLAYER_SQL = PENDING / 'rev_20261206_01_coa_raid_flex_five_players.sql'
DEFINE_STUB = '#pragma once\n#include <cstdint>\nusing uint32 = std::uint32_t;\n'


def command(source, include_dirs, exe):
    if os.environ.get('VCToolsInstallDir'):
        compiler = Path(os.environ['VCToolsInstallDir']) / 'bin/Hostx64/x64/cl.exe'
        includes = ['/I' + str(path) for path in include_dirs]
        return [str(compiler), '/nologo', '/std:c++20', '/EHsc', '/W4', '/WX', *includes, str(source),
                '/Fe' + str(exe)]
    compiler = shutil.which(os.environ.get('CXX', 'g++'))
    assert compiler, 'Set CXX to a C++20 compiler or run from an MSVC developer environment.'
    includes = ['-I' + str(path) for path in include_dirs]
    return [compiler, '-std=c++20', '-Wall', '-Wextra', '-Werror', *includes, str(source), '-o', str(exe)]


def check_clamp():
    with tempfile.TemporaryDirectory(prefix='coa-raid-flex-size-') as directory:
        target = Path(directory)
        (target / 'Define.h').write_text(DEFINE_STUB)
        exe = target / 'clamp.exe'
        subprocess.run(command(HERE / 'test_clamp.cpp', [target, MODULE_SRC], exe), cwd=directory, check=True,
                       timeout=60)
        subprocess.run([str(exe)], cwd=directory, check=True, timeout=15)


def item_count(rows, players):
    count = 0
    for min_players, items in rows:
        if players >= min_players:
            count = items
    return count


def check_item_bands():
    db = sqlite3.connect(':memory:')
    db.execute('CREATE TABLE coa_mc_item_count (MinPlayers INT PRIMARY KEY, ItemCount INT)')
    base = re.search(r'DELETE FROM `coa_mc_item_count`;.*?;\n', ITEM_COUNT_SQL.read_text(), re.S)
    assert base, 'Molten Core item count rows not found'
    db.executescript(base.group(0))
    five = FIVE_PLAYER_SQL.read_text()
    db.executescript(five)
    snapshot = list(db.iterdump())
    db.executescript(five)
    assert list(db.iterdump()) == snapshot, 'Reapplying the update must not change the bands'
    rows = db.execute('SELECT MinPlayers, ItemCount FROM coa_mc_item_count ORDER BY MinPlayers').fetchall()
    assert rows == [(5, 1), (10, 2), (15, 3), (20, 4)], rows
    expected = {5: 1, 9: 1, 10: 2, 14: 2, 15: 3, 19: 3, 20: 4, 25: 4}
    for players, items in expected.items():
        assert item_count(rows, players) == items, (players, item_count(rows, players))


def main():
    check_clamp()
    check_item_bands()
    print('PASS: flex raid size clamps to 5..25 and 5-9 player Molten Core kills draw one flex item')


if __name__ == '__main__':
    main()
