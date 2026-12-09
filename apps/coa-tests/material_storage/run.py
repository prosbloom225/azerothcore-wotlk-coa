import os
from pathlib import Path
import re
import shutil
import sqlite3
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
POLICY = ROOT / 'src/server/coa/CoAMaterialStoragePolicy.h'
STORAGE = ROOT / 'src/server/coa/CoAMaterialStorage.cpp'
SPELL = ROOT / 'src/server/game/Spells/Spell.cpp'
SCHEMA = ROOT / 'data/sql/updates/pending_db_characters/rev_20261209_01_coa_material_storage.sql'
CONFIG = ROOT / 'src/server/coa/conf/coa.conf.dist'
LOADER = ROOT / 'src/server/coa/CoAScriptLoader.cpp'


def read(path):
    return path.read_text(encoding='utf-8')


def run_policy_harness():
    policy = re.sub(r'^#include "[^"]+"\n', '', read(POLICY), flags=re.M)
    code = read(HERE / 'harness.cpp').replace('// ACTUAL_POLICY', policy)
    compiler = shutil.which(os.environ.get('CXX', 'cl.exe' if os.name == 'nt' else 'c++'))
    assert compiler
    with tempfile.TemporaryDirectory(prefix='coa-material-storage-') as directory:
        out = Path(directory)
        cpp = out / 'harness.cpp'
        exe = out / ('harness.exe' if os.name == 'nt' else 'harness')
        cpp.write_text(code, encoding='utf-8')
        flags = (['/nologo', '/std:c++20', '/EHsc', str(cpp), '/Fe' + str(exe)]
                 if Path(compiler).stem.lower() == 'cl' else ['-std=c++20', str(cpp), '-o', str(exe)])
        subprocess.run([compiler, *flags], cwd=out, check=True, timeout=120)
        subprocess.run([str(exe)], cwd=out, check=True, timeout=30)


def check_schema():
    db = sqlite3.connect(':memory:')
    db.executescript(re.sub(r'\) ENGINE=InnoDB[^;]*;', ');', read(SCHEMA)))
    db.execute('INSERT INTO coa_material_storage VALUES (1, 10940, 3)')
    db.execute('INSERT INTO coa_material_storage VALUES (2, 10940, 4)')
    try:
        db.execute('INSERT INTO coa_material_storage VALUES (1, 10940, 9)')
    except sqlite3.IntegrityError:
        pass
    else:
        raise AssertionError('one row per account and item')
    db.executescript(re.sub(r'\) ENGINE=InnoDB[^;]*;', ');', read(SCHEMA)))
    assert db.execute('SELECT SUM(count) FROM coa_material_storage').fetchone()[0] == 7, 'rerun keeps rows'


def check_engine_untouched():
    assert 'MaterialStorage' not in read(SPELL), 'the client checks bag reagents itself; crafts withdraw first'


def check_trade_skill_scan_is_bounded(lua):
    override = lua[lua.index('GetTradeSkillInfo = function'):lua.index('local pending')]
    gate = override.index('shownInTradeSkillFrame(skill)')
    assert gate < override.index('GetTradeSkillNumReagents(skill)'), 'only shown recipes read their reagents'
    shown = lua[lua.index('local function shownInTradeSkillFrame'):lua.index('local skillInfo')]
    for needle in ('TradeSkillFrame:IsShown()', 'GetTradeSkillSelectionIndex()',
                   'FauxScrollFrame_GetOffset(TradeSkillListScrollFrame)', 'TRADE_SKILLS_DISPLAYED'):
        assert needle in shown, needle
    assert 'GetTradeSkillReagent' not in shown


def check_client_lua():
    storage = read(STORAGE)
    lua = re.search(r'R"lua\((.*?)\)lua"', storage, re.S)[1]
    for needle in ('DoTradeSkill = function', 'send("PREPARE "', '"READY "', 'GetTradeSkillReagentInfo = function',
                   'UIDropDownMenu_Initialize(professionMenu', 'UIDropDownMenu_Initialize(sortMenu',
                   'info.text = "All"', 'sortMode = "name"', '"Alphabetical"', '"Quantity"',
                   'strlower(name):find(query, 1, true)', 'message:sub(1, 2) == "P "', '"(%d+):(%d+):(%d+)"'):
        assert needle in lua, needle
    assert 'state.selected = {}' not in lua and 'selected = {}' in lua, 'All professions is the default'
    assert 'SETTLE' not in lua, 'prepared reagents stay in the bags'
    check_trade_skill_scan_is_bounded(lua)
    interpreter = shutil.which('lua5.1') or shutil.which('lua')
    if interpreter:
        subprocess.run([interpreter, '-e', 'assert(loadstring(io.read("*a")))'], input=lua, text=True, check=True,
                       timeout=30)


def check_wiring():
    assert re.search(r'^CoA\.MaterialStorage\.Enable = 1$', read(CONFIG), re.M)
    configured = re.search(r'^CoA\.MaterialStorage\.Subclasses = "([^"]*)"$', read(CONFIG), re.M)[1]
    default = re.search(r'DefaultSubclasses\[\] = "([^"]*)"', read(POLICY))[1]
    assert configured == default == '1,4,5,6,7,8,9,10,11,12,13', (configured, default)
    loader = read(LOADER)
    assert 'void AddSC_CoAMaterialStorage();' in loader and '    AddSC_CoAMaterialStorage();' in loader
    storage = read(STORAGE)
    for needle in ('SaveInventoryAndGoldToDB', 'IsBot()', 'SplitReagent', 'RunAscensionClientLua',
                   '"COAMATS"', '"PREPARE "', 'MaxPrepareTimes = 100'):
        assert needle in storage, needle
    ready = storage[storage.index('bool Ready('):]
    assert 'IsLoaded(AccountOf(player))' in ready[:ready.index('return true;')], 'commands need a loaded store'


def main():
    run_policy_harness()
    check_schema()
    check_engine_untouched()
    check_client_lua()
    check_wiring()
    print('material storage: ok')


if __name__ == '__main__':
    main()
