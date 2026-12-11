from pathlib import Path
import re
import shutil
import subprocess

ROOT = Path(__file__).resolve().parents[3]
SOURCE = ROOT / 'modules/mod-coa-mythic-plus/src/MythicPlus.cpp'

FIXTURE = r'''
local inventoryKey = function() return 1233263 end
C_Keystones = {GetKeystoneInInventoryItemID = inventoryKey}

assert(sendSelection(60009) == "skipped: socket API unavailable")

local rendered = {}
local hooks = 0
local function render(self)
    assert(self == SocketKeystoneFrame)
    assert(not self.renderFailure, "render failure")
    table.insert(rendered, C_Keystones.GetKeystoneInInventoryItemID())
end

SocketKeystoneFrame = {
    SetKeystone = render,
    HookScript = function(self, event, fn)
        assert(event == "OnUpdate")
        hooks = hooks + 1
        self.OnUpdate = fn
    end
}
local socket = SocketKeystoneFrame
socket:SetKeystone()
assert(rendered[1] == 1233263)

assert(sendSelection(60009) == "applied")
socket:SetKeystone()
socket:OnUpdate()
assert(#rendered == 2 and rendered[2] == 60009)

assert(sendSelection(1200898) == "applied")
socket:OnUpdate()
socket:OnUpdate()
assert(#rendered == 3 and rendered[3] == 1200898)
assert(hooks == 1 and C_Keystones.GetKeystoneInInventoryItemID == inventoryKey)

socket:SetKeystone()
assert(rendered[4] == 1200898)

socket.renderFailure = true
local ok, message = pcall(socket.SetKeystone, socket)
assert(not ok and message:find("render failure", 1, true))
assert(C_Keystones.GetKeystoneInInventoryItemID == inventoryKey)
'''


def main():
    lua = shutil.which('lua5.1') or shutil.which('lua')
    if not lua:
        raise SystemExit('Lua 5.1 is required for the Mythic+ socket hot patch regression.')
    source = SOURCE.read_text(encoding='utf-8')
    patch = re.search(r'SocketKeystoneLua = R"lua\((.*?)\)lua";', source, re.S).group(1)
    launcher = 'local function sendSelection(item)\n' + patch + '\nend\n'
    subprocess.run([lua, '-'], input=launcher + FIXTURE, text=True, check=True, timeout=30)


if __name__ == '__main__':
    main()
