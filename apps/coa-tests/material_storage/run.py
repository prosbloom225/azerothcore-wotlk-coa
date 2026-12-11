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


CLIENT_STUBS = r"""
sent, calls, tradeSkillUpdates, crafts = {}, {}, 0, {}
local function forbidden(name)
  _G[name] = function() error(name .. " reads the client item cache") end
end
forbidden("GetItemInfo")
forbidden("GetTradeSkillReagentItemLink")
forbidden("GetTradeSkillNumReagents")
frames = {}
local function stub()
  local object = { scripts = {}, shown = false, text = "" }
  local methods = {
    SetScript = function(self, name, handler) self.scripts[name] = handler end,
    Show = function(self)
      self.shown = true
      if self.scripts.OnShow then self.scripts.OnShow(self) end
    end,
    Hide = function(self) self.shown = false end,
    IsShown = function(self) return self.shown end,
    GetText = function(self) return self.text end,
    SetText = function(self, text) self.text = text end,
    HasFocus = function() return false end,
    CreateFontString = function() return stub() end,
    CreateTexture = function() return stub() end,
  }
  return setmetatable(object, { __index = function(_, key) return methods[key] or function() end end })
end
CreateFrame = function()
  local frame = stub()
  frames[#frames + 1] = frame
  return frame
end
UIParent, GameTooltip, UIErrorsFrame = stub(), stub(), stub()
TradeSkillFrame, TradeSkillListScrollFrame = stub(), stub()
UISpecialFrames, SlashCmdList, TRADE_SKILLS_DISPLAYED = {}, {}, 8
tinsert, strlower = table.insert, string.lower
strtrim = function(text) return (text:gsub("^%s+", ""):gsub("%s+$", "")) end
wipe = function(t) for key in pairs(t) do t[key] = nil end return t end
bit = { band = function(a, b)
  local result, place = 0, 1
  while a > 0 and b > 0 do
    if a % 2 == 1 and b % 2 == 1 then result = result + place end
    a, b, place = math.floor(a / 2), math.floor(b / 2), place * 2
  end
  return result
end }
for _, name in ipairs({ "UIDropDownMenu_SetWidth", "UIDropDownMenu_Initialize", "UIDropDownMenu_SetText",
    "UIDropDownMenu_AddButton", "CloseDropDownMenus", "ToggleDropDownMenu", "FauxScrollFrame_Update",
    "FauxScrollFrame_SetOffset", "FauxScrollFrame_OnVerticalScroll", "GameTooltip_Hide" }) do
  _G[name] = function() end
end
UIDropDownMenu_CreateInfo = function() return {} end
FauxScrollFrame_GetOffset = function() return 0 end
GetItemQualityColor = function() return 1, 1, 1 end
GetItemIcon = function(itemId) return "icon" .. itemId end
UnitName = function() return "Tester" end
GetTime = function() return 0 end
SendAddonMessage = function(prefix, body) sent[#sent + 1] = body end
TradeSkillFrame_Update = function() tradeSkillUpdates = tradeSkillUpdates + 1 end
GetTradeSkillLine = function() return "Enchanting" end
GetTradeSkillSelectionIndex = function() return 1 end
GetTradeSkillInfo = function(skill)
  calls[#calls + 1] = skill
  return "Runed Copper Rod", "easy", 0, nil, nil
end
GetTradeSkillReagentInfo = function() return "Strange Dust", "dust", 3, 1 end
GetTradeSkillRecipeLink = function(skill) return "|cffffd000|Henchant:7418|h[Enchant]|h|r" end
GetItemCount = function(itemId) return itemId == 10940 and 1 or 0 end
DoTradeSkill = function(index, times) crafts[#crafts + 1] = times end
"""

CLIENT_SCENARIO = r"""
local events
for _, frame in ipairs(frames) do
  if frame.scripts.OnEvent then events = frame end
end
local function deliver(body) events.scripts.OnEvent(events, "CHAT_MSG_ADDON", "COAMATS", body) end
assert(sent[1] == "LIST", "the chunk asks for the storage contents")
deliver("BEGIN")
deliver("P 333:Enchanting")
deliver("I 10940:20:1")
deliver("N 10940:1:Strange Dust")
deliver("END")
TradeSkillFrame.shown = true
events.scripts.OnEvent(events, "TRADE_SKILL_SHOW")
assert(sent[#sent] == "RECIPES 333", "opening a profession asks for its recipes: " .. tostring(sent[#sent]))
local asked = #sent
events.scripts.OnEvent(events, "TRADE_SKILL_SHOW")
assert(#sent == asked, "recipes are asked once per profession")
deliver("R 7418:10940:3")
deliver("RECIPES 333")
assert(tradeSkillUpdates > 0, "recipes refresh the trade skill window")
local _, _, available = GetTradeSkillInfo(1)
assert(available == 7, "bags 1 + storage 20 make 7 crafts of 3: " .. tostring(available))
local _, _, _, have = GetTradeSkillReagentInfo(1, 1)
assert(have == 21, "reagent count includes storage: " .. tostring(have))
local _, _, offscreen = GetTradeSkillInfo(40)
assert(offscreen == 0, "recipes off screen keep the stock count")
CoAMaterialStorage.Toggle()
local row = CoAMaterialStorage.sorted[1]
assert(row and row.name == "Strange Dust" and row.texture == "icon10940", "the window names stored items")
DoTradeSkill(1, 5)
assert(sent[#sent] == "PREPARE 7418 5" and #crafts == 0, "a craft short in the bags prepares first")
print("material storage client: ok")
"""


def check_client_scenario(lua, interpreter):
    program = CLIENT_STUBS + lua + CLIENT_SCENARIO
    result = subprocess.run([interpreter, '-'], input=program, text=True, capture_output=True, timeout=30)
    assert result.returncode == 0 and 'material storage client: ok' in result.stdout, result.stderr


def check_no_item_cache_reads(lua):
    for name in ('GetItemInfo', 'GetTradeSkillReagentItemLink', 'GetTradeSkillNumReagents'):
        assert name not in lua, name + ' blocks on a cold item cache'
    shown = lua[lua.index('local function shownInTradeSkillFrame'):lua.index('local function craftableFromStorage')]
    for needle in ('TradeSkillFrame:IsShown()', 'GetTradeSkillSelectionIndex()',
                   'FauxScrollFrame_GetOffset(TradeSkillListScrollFrame)', 'TRADE_SKILLS_DISPLAYED'):
        assert needle in shown, needle


def check_client_lua():
    storage = read(STORAGE)
    lua = re.search(r'R"lua\((.*?)\)lua"', storage, re.S)[1]
    for needle in ('DoTradeSkill = function', 'send("PREPARE "', '"READY "', 'GetTradeSkillReagentInfo = function',
                   'UIDropDownMenu_Initialize(professionMenu', 'UIDropDownMenu_Initialize(sortMenu',
                   'info.text = "All"', 'sortMode = "name"', '"Alphabetical"', '"Quantity"',
                   'strlower(name):find(query, 1, true)', 'message:sub(1, 2) == "P "', '"(%d+):(%d+):(%d+)"',
                   'RegisterEvent("TRADE_SKILL_SHOW")', 'send("RECIPES "'):
        assert needle in lua, needle
    assert 'state.selected = {}' not in lua and 'selected = {}' in lua, 'All professions is the default'
    assert 'SETTLE' not in lua, 'prepared reagents stay in the bags'
    check_no_item_cache_reads(lua)
    interpreter = shutil.which('lua5.1') or shutil.which('lua')
    if interpreter:
        subprocess.run([interpreter, '-e', 'assert(loadstring(io.read("*a")))'], input=lua, text=True, check=True,
                       timeout=30)
        check_client_scenario(lua, interpreter)


def check_wiring():
    assert re.search(r'^CoA\.MaterialStorage\.Enable = 1$', read(CONFIG), re.M)
    configured = re.search(r'^CoA\.MaterialStorage\.Subclasses = "([^"]*)"$', read(CONFIG), re.M)[1]
    default = re.search(r'DefaultSubclasses\[\] = "([^"]*)"', read(POLICY))[1]
    assert configured == default == '1,4,5,6,7,8,9,10,11,12,13', (configured, default)
    loader = read(LOADER)
    assert 'void AddSC_CoAMaterialStorage();' in loader and '    AddSC_CoAMaterialStorage();' in loader
    storage = read(STORAGE)
    for needle in ('SaveInventoryAndGoldToDB', 'IsBot()', 'SplitReagent', 'RunAscensionClientLua',
                   '"COAMATS"', '"PREPARE "', '"RECIPES "', 'EncodeNames', 'EncodeRecipes', 'MaxPrepareTimes = 100'):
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
