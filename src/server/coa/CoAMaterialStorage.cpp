/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */
#include "AscensionClientLua.h"
#include "Bag.h"
#include "Chat.h"
#include "ChatCommand.h"
#include "CoAMaterialStoragePolicy.h"
#include "CommandScript.h"
#include "Config.h"
#include "DBCStores.h"
#include "DatabaseEnv.h"
#include "Log.h"
#include "Item.h"
#include "ObjectAccessor.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "PlayerScript.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "StringFormat.h"
#include "WorldPacket.h"
#include "WorldScript.h"
#include "WorldSession.h"
#include <algorithm>
#include <atomic>
#include <cstdio>
#include <iterator>
#include <map>
#include <mutex>
#include <shared_mutex>
#include <string>
#include <unordered_map>
#include <vector>

using namespace Acore::ChatCommands;

namespace
{
using namespace CoAMaterialStoragePolicy;

constexpr char AddonPrefix[] = "COAMATS";
constexpr char LuaToken[] = "COA_MATERIAL_STORAGE";
constexpr uint32 LuaRequirementType = 28;
constexpr uint32 LuaRequirementRow = 16268;
constexpr Milliseconds LoginLuaDelay = 5s;
constexpr uint32 MaxPrepareTimes = 100;

struct AccountStore
{
    uint32 Refs = 0;
    std::map<uint32, uint32> Items;
};

std::atomic<bool> Enabled{false};
std::shared_mutex SubclassLock;
std::vector<uint32> Subclasses = ParseSubclasses(DefaultSubclasses);
std::mutex StoreLock;
std::unordered_map<uint32, AccountStore> Stores;

bool IsStorableTemplate(ItemTemplate const* proto)
{
    if (!proto)
        return false;
    std::shared_lock<std::shared_mutex> guard(SubclassLock);
    return IsStorable({proto->Class, proto->SubClass, uint32(std::max(proto->Stackable, 0)), proto->Bonding,
        uint32(proto->Flags), proto->Duration}, Subclasses);
}

bool IsPlainInstance(Item const* item)
{
    if (item->IsSoulBound() || item->IsRefundable() || item->IsWrapped() || item->IsInTrade())
        return false;
    for (uint32 slot = 0; slot < MAX_ENCHANTMENT_SLOT; ++slot)
        if (item->GetEnchantmentId(EnchantmentSlot(slot)))
            return false;
    return true;
}

bool UsesStore(Player const* player)
{
    return Enabled && player && player->GetSession() && !player->GetSession()->IsBot();
}

uint32 AccountOf(Player const* player)
{
    return player->GetSession()->GetAccountId();
}

std::string RowSql(uint32 account, uint32 item, uint32 count)
{
    if (!count)
        return Acore::StringFormat("DELETE FROM `coa_material_storage` WHERE `account` = {} AND `item` = {}",
            account, item);
    return Acore::StringFormat("REPLACE INTO `coa_material_storage` (`account`, `item`, `count`) VALUES ({}, {}, {})",
        account, item, count);
}

std::map<uint32, uint32> LoadRows(uint32 account)
{
    std::map<uint32, uint32> items;
    if (QueryResult result = CharacterDatabase.Query(
        "SELECT `item`, `count` FROM `coa_material_storage` WHERE `account` = {}", account))
    {
        do
        {
            Field* fields = result->Fetch();
            if (uint32 const count = fields[1].Get<uint32>())
                items[fields[0].Get<uint32>()] = count;
        } while (result->NextRow());
    }
    return items;
}

void Acquire(uint32 account)
{
    std::map<uint32, uint32> rows = LoadRows(account);
    std::lock_guard<std::mutex> guard(StoreLock);
    AccountStore& store = Stores[account];
    if (store.Refs++ == 0)
        store.Items = std::move(rows);
}

void Release(uint32 account)
{
    std::lock_guard<std::mutex> guard(StoreLock);
    auto it = Stores.find(account);
    if (it != Stores.end() && --it->second.Refs == 0)
        Stores.erase(it);
}

bool IsLoaded(uint32 account)
{
    std::lock_guard<std::mutex> guard(StoreLock);
    return Stores.count(account) != 0;
}

uint32 Stored(uint32 account, uint32 item)
{
    std::lock_guard<std::mutex> guard(StoreLock);
    auto store = Stores.find(account);
    if (store == Stores.end())
        return 0;
    auto entry = store->second.Items.find(item);
    return entry == store->second.Items.end() ? 0 : entry->second;
}

struct ProfessionIndex
{
    Professions List;
    std::unordered_map<uint32, uint32> ItemMasks;
    std::map<uint32, Recipes> SkillRecipes;
};

bool IsProfessionSkill(SkillLineEntry const* skill)
{
    return skill && (skill->categoryId == SKILL_CATEGORY_PROFESSION || skill->categoryId == SKILL_CATEGORY_SECONDARY);
}

template<class Visit>
void ForEachRecipeReagent(Visit visit)
{
    for (SkillLineAbilityEntry const* ability : sSkillLineAbilityStore)
    {
        SkillLineEntry const* skill = sSkillLineStore.LookupEntry(ability->SkillLine);
        SpellInfo const* spell = IsProfessionSkill(skill) ? sSpellMgr->GetSpellInfo(ability->Spell) : nullptr;
        if (!spell)
            continue;
        for (uint32 i = 0; i < MAX_SPELL_REAGENTS; ++i)
            if (spell->Reagent[i] > 0)
                visit(skill, uint32(spell->Reagent[i]));
    }
}

ProfessionIndex BuildProfessionIndex()
{
    ProfessionIndex index;
    std::map<uint32, std::string> names;
    ForEachRecipeReagent([&](SkillLineEntry const* skill, uint32)
    {
        names.try_emplace(skill->id, skill->name[0] ? skill->name[0] : "");
    });
    for (auto const& [skill, name] : names)
        index.List.emplace_back(skill, name);
    std::sort(index.List.begin(), index.List.end(), [](auto const& a, auto const& b) { return a.second < b.second; });
    if (index.List.size() > 32)
        index.List.resize(32);
    ForEachRecipeReagent([&](SkillLineEntry const* skill, uint32 item)
    {
        if (uint32 const bit = ProfessionBit(index.List, skill->id))
            index.ItemMasks[item] |= bit;
    });
    for (SkillLineAbilityEntry const* ability : sSkillLineAbilityStore)
    {
        SkillLineEntry const* skill = sSkillLineStore.LookupEntry(ability->SkillLine);
        SpellInfo const* spell = IsProfessionSkill(skill) ? sSpellMgr->GetSpellInfo(ability->Spell) : nullptr;
        if (!spell)
            continue;
        Recipe recipe{spell->Id, {}};
        for (uint32 i = 0; i < MAX_SPELL_REAGENTS; ++i)
            if (spell->Reagent[i] > 0 && spell->ReagentCount[i])
                recipe.Reagents.emplace_back(uint32(spell->Reagent[i]), spell->ReagentCount[i]);
        if (!recipe.Reagents.empty())
            index.SkillRecipes[skill->id].push_back(std::move(recipe));
    }
    LOG_INFO("server.loading", ">> Material storage: {} professions use {} reagent items",
        index.List.size(), index.ItemMasks.size());
    return index;
}

ProfessionIndex const& GetProfessionIndex()
{
    static ProfessionIndex const index = BuildProfessionIndex();
    return index;
}

uint32 ProfessionMask(uint32 item)
{
    auto const& masks = GetProfessionIndex().ItemMasks;
    auto it = masks.find(item);
    return it == masks.end() ? 0 : it->second;
}

Entries Snapshot(uint32 account)
{
    std::vector<std::pair<uint32, uint32>> items;
    {
        std::lock_guard<std::mutex> guard(StoreLock);
        auto store = Stores.find(account);
        if (store == Stores.end())
            return {};
        items.assign(store->second.Items.begin(), store->second.Items.end());
    }
    Entries entries;
    for (auto const& [item, count] : items)
        entries.push_back({item, count, ProfessionMask(item)});
    return entries;
}

uint32 Adjust(uint32 account, uint32 item, int64 delta)
{
    std::lock_guard<std::mutex> guard(StoreLock);
    auto store = Stores.find(account);
    if (store == Stores.end())
        return 0;
    uint32& count = store->second.Items[item];
    int64 const next = std::clamp<int64>(int64(count) + delta, 0, 0xFFFFFFFFll);
    count = uint32(next);
    if (!count)
        store->second.Items.erase(item);
    return uint32(next);
}

bool TryTake(uint32 account, uint32 item, uint32 count, uint32& left)
{
    std::lock_guard<std::mutex> guard(StoreLock);
    auto store = Stores.find(account);
    if (store == Stores.end())
        return false;
    auto entry = store->second.Items.find(item);
    if (entry == store->second.Items.end() || entry->second < count)
        return false;
    entry->second -= count;
    left = entry->second;
    if (!left)
        store->second.Items.erase(entry);
    return true;
}

void SendAddon(Player* player, std::string const& body)
{
    WorldPacket packet;
    ChatHandler::BuildChatPacket(packet, CHAT_MSG_WHISPER, LANG_ADDON, player, player,
        std::string(AddonPrefix) + "\t" + body);
    player->SendDirectMessage(&packet);
}

ItemNames NamesOf(Player* player, Entries const& entries)
{
    LocaleConstant const locale = player->GetSession()->GetSessionDbLocaleIndex();
    ItemNames names;
    for (Entry const& entry : entries)
    {
        ItemTemplate const* proto = sObjectMgr->GetItemTemplate(entry.Item);
        if (!proto)
            continue;
        std::string name = proto->Name1;
        if (ItemLocale const* localized = sObjectMgr->GetItemLocale(entry.Item))
            ObjectMgr::GetLocaleString(localized->Name, locale, name);
        names.push_back({entry.Item, proto->Quality, std::move(name)});
    }
    return names;
}

void PushContents(Player* player)
{
    if (!UsesStore(player))
        return;
    Entries const entries = Snapshot(AccountOf(player));
    SendAddon(player, "BEGIN");
    for (std::string const& body : EncodeProfessions(GetProfessionIndex().List))
        SendAddon(player, body);
    for (std::string const& body : EncodeEntries(entries))
        SendAddon(player, body);
    for (std::string const& body : EncodeNames(NamesOf(player, entries)))
        SendAddon(player, body);
    SendAddon(player, "END");
}

bool UsesStorableReagent(Recipe const& recipe)
{
    return std::any_of(recipe.Reagents.begin(), recipe.Reagents.end(), [](auto const& reagent)
    {
        return IsStorableTemplate(sObjectMgr->GetItemTemplate(reagent.first));
    });
}

void PushRecipes(Player* player, uint32 skill)
{
    Recipes recipes;
    for (auto const& [line, lineRecipes] : GetProfessionIndex().SkillRecipes)
        if (!skill || line == skill)
            std::copy_if(lineRecipes.begin(), lineRecipes.end(), std::back_inserter(recipes), UsesStorableReagent);
    for (std::string const& body : EncodeRecipes(recipes))
        SendAddon(player, body);
    SendAddon(player, Acore::StringFormat("RECIPES {}", skill));
}

std::string ItemLink(ItemTemplate const* proto)
{
    return Acore::StringFormat("|c{:08x}|Hitem:{}:0:0:0:0:0:0:0:0|h[{}]|h|r", ItemQualityColors[proto->Quality],
        proto->ItemId, proto->Name1);
}

void CommitWithInventory(Player* player, std::vector<std::pair<uint32, uint32>> const& rows)
{
    CharacterDatabaseTransaction trans = CharacterDatabase.BeginTransaction();
    player->SaveInventoryAndGoldToDB(trans);
    for (auto const& [item, count] : rows)
        trans->Append(RowSql(AccountOf(player), item, count));
    CharacterDatabase.CommitTransaction(trans);
}

template<class Visit>
void ForEachBagItem(Player* player, Visit visit)
{
    for (uint8 slot = INVENTORY_SLOT_ITEM_START; slot < INVENTORY_SLOT_ITEM_END; ++slot)
        if (Item* item = player->GetItemByPos(INVENTORY_SLOT_BAG_0, slot))
            visit(item, INVENTORY_SLOT_BAG_0, slot);
    for (uint8 bagSlot = INVENTORY_SLOT_BAG_START; bagSlot < INVENTORY_SLOT_BAG_END; ++bagSlot)
        if (Bag* bag = player->GetBagByPos(bagSlot))
            for (uint32 slot = 0; slot < bag->GetBagSize(); ++slot)
                if (Item* item = bag->GetItemByPos(uint8(slot)))
                    visit(item, bagSlot, uint8(slot));
}

void Deposit(Player* player, ChatHandler* handler)
{
    struct Stack { uint8 Bag; uint8 Slot; uint32 Entry; uint32 Count; };
    std::vector<Stack> stacks;
    ForEachBagItem(player, [&](Item* item, uint8 bag, uint8 slot)
    {
        if (IsStorableTemplate(item->GetTemplate()) && IsPlainInstance(item))
            stacks.push_back({bag, slot, item->GetEntry(), item->GetCount()});
    });
    if (stacks.empty())
    {
        handler->SendSysMessage("You carry no materials that material storage accepts.");
        return;
    }

    uint32 const account = AccountOf(player);
    std::map<uint32, uint32> deposited;
    for (Stack const& stack : stacks)
    {
        player->DestroyItem(stack.Bag, stack.Slot, true);
        deposited[stack.Entry] += stack.Count;
    }
    std::vector<std::pair<uint32, uint32>> rows;
    uint32 total = 0;
    for (auto const& [entry, count] : deposited)
    {
        rows.emplace_back(entry, Adjust(account, entry, count));
        total += count;
    }
    CommitWithInventory(player, rows);
    handler->PSendSysMessage("Deposited {} materials of {} kinds into material storage.", total, deposited.size());
    PushContents(player);
}

uint32 MoveToBags(Player* player, ItemTemplate const* proto, uint32 requested)
{
    uint32 const account = AccountOf(player);
    uint32 want = std::min(requested, Stored(account, proto->ItemId));
    if (!want)
        return 0;

    ItemPosCountVec dest;
    uint32 noSpace = 0;
    if (player->CanStoreNewItem(NULL_BAG, NULL_SLOT, dest, proto->ItemId, want, &noSpace) != EQUIP_ERR_OK)
    {
        want = want > noSpace ? want - noSpace : 0;
        dest.clear();
        if (!want || player->CanStoreNewItem(NULL_BAG, NULL_SLOT, dest, proto->ItemId, want) != EQUIP_ERR_OK)
        {
            player->SendEquipError(EQUIP_ERR_INVENTORY_FULL, nullptr, nullptr, proto->ItemId);
            return 0;
        }
    }

    uint32 left = 0;
    if (!TryTake(account, proto->ItemId, want, left))
        return 0;
    if (Item* item = player->StoreNewItem(dest, proto->ItemId, true))
        player->SendNewItem(item, want, true, false);
    CommitWithInventory(player, {{proto->ItemId, left}});
    return want;
}

void Withdraw(Player* player, ChatHandler* handler, ItemTemplate const* proto, uint32 requested)
{
    if (!IsStorableTemplate(proto))
    {
        handler->SendSysMessage("Material storage does not hold that item.");
        return;
    }
    if (!Stored(AccountOf(player), proto->ItemId))
    {
        handler->PSendSysMessage("You have no {} in material storage.", ItemLink(proto));
        return;
    }
    if (uint32 const moved = MoveToBags(player, proto, requested ? requested : proto->GetMaxStackSize()))
        handler->PSendSysMessage("Withdrew {} x{} from material storage ({} left).", ItemLink(proto), moved,
            Stored(AccountOf(player), proto->ItemId));
    PushContents(player);
}

uint32 Prepare(Player* player, uint32 spellId, uint32 times)
{
    SpellInfo const* spell = sSpellMgr->GetSpellInfo(spellId);
    if (!spell || !player->HasSpell(spellId))
        return 0;
    times = std::clamp(times, 1u, MaxPrepareTimes);
    uint32 moved = 0;
    for (uint32 i = 0; i < MAX_SPELL_REAGENTS; ++i)
    {
        if (spell->Reagent[i] <= 0 || !spell->ReagentCount[i])
            continue;
        ItemTemplate const* proto = sObjectMgr->GetItemTemplate(uint32(spell->Reagent[i]));
        if (!IsStorableTemplate(proto))
            continue;
        uint32 const fromStore = SplitReagent(player->GetItemCount(proto->ItemId),
            Stored(AccountOf(player), proto->ItemId), spell->ReagentCount[i] * times).FromStore;
        if (fromStore)
            moved += MoveToBags(player, proto, fromStore);
    }
    if (moved)
        PushContents(player);
    return moved;
}

void List(Player* player, ChatHandler* handler)
{
    Entries const entries = Snapshot(AccountOf(player));
    if (entries.empty())
    {
        handler->SendSysMessage("Your material storage is empty. Use .materials deposit to store materials.");
        return;
    }
    std::vector<std::pair<ItemTemplate const*, uint32>> rows;
    for (Entry const& entry : entries)
        if (ItemTemplate const* proto = sObjectMgr->GetItemTemplate(entry.Item))
            rows.emplace_back(proto, entry.Count);
    std::sort(rows.begin(), rows.end(), [](auto const& a, auto const& b) { return a.first->Name1 < b.first->Name1; });
    handler->PSendSysMessage("Material storage ({} kinds):", rows.size());
    for (auto const& [proto, count] : rows)
        handler->PSendSysMessage("  {} x{}", ItemLink(proto), count);
}

bool Ready(ChatHandler* handler, Player*& player)
{
    player = handler->GetSession() ? handler->GetSession()->GetPlayer() : nullptr;
    if (!player)
        return false;
    if (!UsesStore(player) || !IsLoaded(AccountOf(player)))
    {
        handler->SendSysMessage("Material storage is not available.");
        return false;
    }
    return true;
}

constexpr char ClientLua[] = R"lua(
if not CoAMaterialStorage then
  local PREFIX = "COAMATS"
  local ROWS = 14
  local ROW_HEIGHT = 22
  local state = { counts = {}, masks = {}, names = {}, recipes = {}, requested = {}, professions = {},
    selected = {}, sortMode = "name", sorted = {} }
  CoAMaterialStorage = state

  local function send(body)
    SendAddonMessage(PREFIX, body, "WHISPER", UnitName("player"))
  end

  function state.Stored(itemId)
    return state.counts[itemId] or 0
  end

  local function recipeOf(skill)
    local link = GetTradeSkillRecipeLink(skill)
    local spellId = link and tonumber(link:match("enchant:(%d+)"))
    return spellId, spellId and state.recipes[spellId]
  end

  local reagentInfo = GetTradeSkillReagentInfo
  GetTradeSkillReagentInfo = function(skill, reagent)
    local name, texture, count, playerCount = reagentInfo(skill, reagent)
    if playerCount and next(state.counts) then
      local _, recipe = recipeOf(skill)
      local itemId = recipe and recipe[reagent * 2 - 1]
      if itemId then
        playerCount = playerCount + state.Stored(itemId)
      end
    end
    return name, texture, count, playerCount
  end

  local function shownInTradeSkillFrame(skill)
    if not (TradeSkillFrame and TradeSkillFrame:IsShown() and TradeSkillListScrollFrame) then
      return false
    end
    if skill == GetTradeSkillSelectionIndex() then
      return true
    end
    local offset = FauxScrollFrame_GetOffset(TradeSkillListScrollFrame)
    return skill > offset and skill <= offset + (TRADE_SKILLS_DISPLAYED or 8)
  end

  local function craftableFromStorage(recipe)
    local craftable
    for index = 1, #recipe, 2 do
      local itemId, count = recipe[index], recipe[index + 1]
      local fits = math.floor((GetItemCount(itemId) + state.Stored(itemId)) / count)
      craftable = craftable and math.min(craftable, fits) or fits
    end
    return craftable
  end

  local skillInfo = GetTradeSkillInfo
  GetTradeSkillInfo = function(skill)
    local name, kind, available, expanded, altVerb = skillInfo(skill)
    if kind and kind ~= "header" and next(state.counts) and shownInTradeSkillFrame(skill) then
      local _, recipe = recipeOf(skill)
      local craftable = recipe and craftableFromStorage(recipe)
      if craftable and craftable > (available or 0) then
        available = craftable
      end
    end
    return name, kind, available, expanded, altVerb
  end

  local function shortfall(recipe, times)
    local short, covered = false, true
    for index = 1, #recipe, 2 do
      local itemId, need = recipe[index], recipe[index + 1] * times
      local have = GetItemCount(itemId)
      if have < need then
        short = true
        if have + state.Stored(itemId) < need then
          covered = false
        end
      end
    end
    return short, covered
  end

  local function requestRecipes()
    if not (TradeSkillFrame and TradeSkillFrame:IsShown()) or #state.professions == 0 then
      return
    end
    local line = GetTradeSkillLine()
    local skill = 0
    for _, profession in ipairs(state.professions) do
      if profession.name == line then
        skill = profession.skill
      end
    end
    if not state.requested[skill] then
      state.requested[skill] = true
      send("RECIPES " .. skill)
    end
  end

  local pending
  local doTradeSkill = DoTradeSkill
  DoTradeSkill = function(index, repeatCount)
    local times = math.max(tonumber(repeatCount) or 1, 1)
    local spellId, recipe = recipeOf(index)
    local short, covered = false, false
    if recipe then
      short, covered = shortfall(recipe, times)
    end
    if not short or not covered then
      return doTradeSkill(index, repeatCount)
    end
    pending = { index = index, repeatCount = repeatCount, times = times, spellId = spellId, recipe = recipe,
      at = GetTime() }
    send("PREPARE " .. spellId .. " " .. times)
  end

  local TOP = 104
  local frame = CreateFrame("Frame", "CoAMaterialStorageFrame", UIParent)
  frame:Hide()
  frame:SetSize(360, TOP + 44 + ROWS * ROW_HEIGHT)
  frame:SetPoint("CENTER")
  frame:SetFrameStrata("DIALOG")
  frame:SetToplevel(true)
  frame:EnableMouse(true)
  frame:SetMovable(true)
  frame:RegisterForDrag("LeftButton")
  frame:SetScript("OnDragStart", frame.StartMoving)
  frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
  frame:SetBackdrop({
    bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
    edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
    tile = true, tileSize = 32, edgeSize = 32,
    insets = { left = 11, right = 12, top = 12, bottom = 11 },
  })
  tinsert(UISpecialFrames, "CoAMaterialStorageFrame")

  local title = frame:CreateFontString(nil, "ARTWORK", "GameFontNormal")
  title:SetPoint("TOP", 0, -18)
  title:SetText("Material Storage")

  local close = CreateFrame("Button", nil, frame, "UIPanelCloseButton")
  close:SetPoint("TOPRIGHT", -6, -6)

  local empty = frame:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
  empty:SetPoint("CENTER", 0, -30)

  local search = CreateFrame("EditBox", "CoAMaterialStorageSearch", frame, "InputBoxTemplate")
  search:SetSize(140, 20)
  search:SetPoint("TOPLEFT", 28, -46)
  search:SetAutoFocus(false)
  local searchHint = search:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
  searchHint:SetPoint("LEFT", 2, 0)
  searchHint:SetText("Search")

  local professionMenu = CreateFrame("Frame", "CoAMaterialStorageProfessions", frame, "UIDropDownMenuTemplate")
  professionMenu:SetPoint("TOPRIGHT", 0, -40)
  UIDropDownMenu_SetWidth(professionMenu, 130)

  local sortLabel = frame:CreateFontString(nil, "ARTWORK", "GameFontNormalSmall")
  sortLabel:SetPoint("TOPLEFT", 26, -80)
  sortLabel:SetText("Sort by:")
  local sortMenu = CreateFrame("Frame", "CoAMaterialStorageSort", frame, "UIDropDownMenuTemplate")
  sortMenu:SetPoint("LEFT", sortLabel, "RIGHT", -10, -2)
  UIDropDownMenu_SetWidth(sortMenu, 110)

  local scroll = CreateFrame("ScrollFrame", "CoAMaterialStorageScroll", frame, "FauxScrollFrameTemplate")
  scroll:SetPoint("TOPLEFT", 16, -TOP)
  scroll:SetPoint("BOTTOMRIGHT", -36, 44)

  local function allProfessions()
    return next(state.selected) == nil
  end

  local function selectedMask()
    local mask = 0
    for index, profession in ipairs(state.professions) do
      if state.selected[profession.skill] then
        mask = mask + 2 ^ (index - 1)
      end
    end
    return mask
  end

  local function professionText()
    if allProfessions() then
      return "All professions"
    end
    local count, last = 0
    for _, profession in ipairs(state.professions) do
      if state.selected[profession.skill] then
        count = count + 1
        last = profession.name
      end
    end
    return count == 1 and last or (count .. " professions")
  end

  local rows = {}
  local function refresh()
    local sorted = state.sorted
    wipe(sorted)
    local query = strlower(strtrim(search:GetText() or ""))
    local mask = selectedMask()
    for itemId, count in pairs(state.counts) do
      local known = state.names[itemId]
      local name = known and known.name or ("item " .. itemId)
      local professions = state.masks[itemId] or 0
      if (allProfessions() or bit.band(professions, mask) ~= 0)
        and (query == "" or strlower(name):find(query, 1, true)) then
        sorted[#sorted + 1] = { id = itemId, count = count, name = name, quality = known and known.quality or 1,
          texture = (GetItemIcon and GetItemIcon(itemId)) or "Interface\\Icons\\INV_Misc_QuestionMark" }
      end
    end
    if state.sortMode == "count" then
      table.sort(sorted, function(a, b)
        if a.count ~= b.count then return a.count > b.count end
        return a.name < b.name
      end)
    else
      table.sort(sorted, function(a, b) return a.name < b.name end)
    end
    FauxScrollFrame_Update(scroll, #sorted, ROWS, ROW_HEIGHT)
    local offset = FauxScrollFrame_GetOffset(scroll)
    for index = 1, ROWS do
      local row, entry = rows[index], sorted[offset + index]
      if entry then
        local r, g, b = GetItemQualityColor(entry.quality)
        row.entry = entry
        row.icon:SetTexture(entry.texture)
        row.name:SetText(entry.name)
        row.name:SetTextColor(r, g, b)
        row.count:SetText(entry.count)
        row:Show()
      else
        row.entry = nil
        row:Hide()
      end
    end
    if #sorted > 0 then
      empty:Hide()
    else
      empty:SetText(next(state.counts) and "No stored materials match." or "No materials stored.")
      empty:Show()
    end
  end
  state.Refresh = refresh

  local function restart()
    FauxScrollFrame_SetOffset(scroll, 0)
    scroll:SetVerticalScroll(0)
    refresh()
  end

  scroll:SetScript("OnVerticalScroll", function(self, value)
    FauxScrollFrame_OnVerticalScroll(self, value, ROW_HEIGHT, refresh)
  end)

  search:SetScript("OnTextChanged", function(self)
    if self:GetText() == "" and not self:HasFocus() then searchHint:Show() else searchHint:Hide() end
    restart()
  end)
  search:SetScript("OnEditFocusGained", function() searchHint:Hide() end)
  search:SetScript("OnEditFocusLost", function(self)
    if self:GetText() == "" then searchHint:Show() end
  end)
  search:SetScript("OnEscapePressed", function(self)
    self:SetText("")
    self:ClearFocus()
  end)
  search:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)

  local function professionsChanged()
    UIDropDownMenu_SetText(professionMenu, professionText())
    restart()
    CloseDropDownMenus()
    ToggleDropDownMenu(1, nil, professionMenu)
  end

  UIDropDownMenu_Initialize(professionMenu, function(self, level)
    local info = UIDropDownMenu_CreateInfo()
    info.text = "All"
    info.checked = allProfessions()
    info.keepShownOnClick = true
    info.func = function()
      wipe(state.selected)
      professionsChanged()
    end
    UIDropDownMenu_AddButton(info, level)
    for _, profession in ipairs(state.professions) do
      local skill = profession.skill
      info = UIDropDownMenu_CreateInfo()
      info.text = profession.name
      info.checked = state.selected[skill] and true or false
      info.isNotRadio = true
      info.keepShownOnClick = true
      info.func = function()
        state.selected[skill] = not state.selected[skill] or nil
        professionsChanged()
      end
      UIDropDownMenu_AddButton(info, level)
    end
  end)
  UIDropDownMenu_SetText(professionMenu, professionText())

  local sortModes = { { key = "name", text = "Alphabetical" }, { key = "count", text = "Quantity" } }
  UIDropDownMenu_Initialize(sortMenu, function(self, level)
    for _, mode in ipairs(sortModes) do
      local info = UIDropDownMenu_CreateInfo()
      info.text = mode.text
      info.checked = state.sortMode == mode.key
      info.func = function()
        state.sortMode = mode.key
        UIDropDownMenu_SetText(sortMenu, mode.text)
        restart()
      end
      UIDropDownMenu_AddButton(info, level)
    end
  end)
  UIDropDownMenu_SetText(sortMenu, sortModes[1].text)

  for index = 1, ROWS do
    local row = CreateFrame("Button", nil, frame)
    row:SetSize(304, ROW_HEIGHT)
    row:SetPoint("TOPLEFT", 18, -TOP - (index - 1) * ROW_HEIGHT)
    row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
    row.icon = row:CreateTexture(nil, "ARTWORK")
    row.icon:SetSize(18, 18)
    row.icon:SetPoint("LEFT", 2, 0)
    row.name = row:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    row.name:SetPoint("LEFT", row.icon, "RIGHT", 6, 0)
    row.name:SetJustifyH("LEFT")
    row.count = row:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    row.count:SetPoint("RIGHT", -4, 0)
    row:RegisterForClicks("LeftButtonUp")
    row:SetScript("OnClick", function(self)
      if self.entry then
        send("WITHDRAW " .. self.entry.id .. " " .. (IsShiftKeyDown() and 1 or 0))
      end
    end)
    row:SetScript("OnEnter", function(self)
      if self.entry then
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetHyperlink("item:" .. self.entry.id)
        GameTooltip:AddLine("Click: withdraw a stack. Shift-click: withdraw one.", 0, 1, 0)
        GameTooltip:Show()
      end
    end)
    row:SetScript("OnLeave", GameTooltip_Hide)
    rows[index] = row
  end

  local deposit = CreateFrame("Button", nil, frame, "UIPanelButtonTemplate")
  deposit:SetSize(120, 22)
  deposit:SetPoint("BOTTOM", 0, 16)
  deposit:SetText("Deposit All")
  deposit:SetScript("OnClick", function() send("DEPOSIT") end)

  frame:SetScript("OnShow", function() refresh() send("LIST") end)

  function state.Toggle()
    if frame:IsShown() then frame:Hide() else frame:Show() end
  end

  SLASH_COAMATERIALS1 = "/materials"
  SLASH_COAMATERIALS2 = "/mats"
  SlashCmdList["COAMATERIALS"] = state.Toggle

  local function addTradeSkillButton()
    if state.tradeSkillButton or not TradeSkillFrame then
      return
    end
    local button = CreateFrame("Button", nil, TradeSkillFrame, "UIPanelButtonTemplate")
    button:SetSize(80, 20)
    button:SetPoint("TOPLEFT", TradeSkillFrame, "TOPRIGHT", -36, -48)
    button:SetText("Materials")
    button:SetScript("OnClick", state.Toggle)
    state.tradeSkillButton = button
  end

  local events = CreateFrame("Frame")
  events:RegisterEvent("CHAT_MSG_ADDON")
  events:RegisterEvent("ADDON_LOADED")
  events:RegisterEvent("TRADE_SKILL_SHOW")
  events:SetScript("OnEvent", function(_, event, prefix, message)
    if event == "ADDON_LOADED" then
      if prefix == "Blizzard_TradeSkillUI" then addTradeSkillButton() end
      return
    end
    if event == "TRADE_SKILL_SHOW" then
      requestRecipes()
      return
    end
    if prefix ~= PREFIX or not message then
      return
    end
    if message == "BEGIN" then
      state.incoming = { counts = {}, masks = {}, names = {}, professions = {} }
    elseif message == "END" then
      local incoming = state.incoming or { counts = {}, masks = {}, names = {}, professions = state.professions }
      state.incoming = nil
      state.counts, state.masks, state.professions = incoming.counts, incoming.masks, incoming.professions
      state.names = incoming.names
      local known = {}
      for _, profession in ipairs(state.professions) do
        known[profession.skill] = true
      end
      for skill in pairs(state.selected) do
        if not known[skill] then state.selected[skill] = nil end
      end
      UIDropDownMenu_SetText(professionMenu, professionText())
      if frame:IsShown() then refresh() end
      requestRecipes()
      if TradeSkillFrame and TradeSkillFrame:IsShown() and TradeSkillFrame_Update then
        TradeSkillFrame_Update()
      end
    elseif message:sub(1, 8) == "RECIPES " then
      if TradeSkillFrame and TradeSkillFrame:IsShown() and TradeSkillFrame_Update then
        TradeSkillFrame_Update()
      end
    elseif message:sub(1, 2) == "R " then
      for field in message:sub(3):gmatch("[^,]+") do
        local recipe = {}
        for number in field:gmatch("%d+") do
          recipe[#recipe + 1] = tonumber(number)
        end
        state.recipes[table.remove(recipe, 1)] = recipe
      end
    elseif message:sub(1, 6) == "READY " then
      if pending and tonumber(message:sub(7)) == pending.spellId then
        pending.ready = true
      end
    elseif state.incoming and message:sub(1, 2) == "P " then
      for skill, name in message:sub(3):gmatch("(%d+):([^,]*)") do
        table.insert(state.incoming.professions, { skill = tonumber(skill), name = name })
      end
    elseif state.incoming and message:sub(1, 2) == "I " then
      for itemId, count, mask in message:sub(3):gmatch("(%d+):(%d+):(%d+)") do
        itemId = tonumber(itemId)
        state.incoming.counts[itemId] = tonumber(count)
        state.incoming.masks[itemId] = tonumber(mask)
      end
    elseif state.incoming and message:sub(1, 2) == "N " then
      for itemId, quality, name in message:sub(3):gmatch("(%d+):(%d+):([^,]*)") do
        state.incoming.names[tonumber(itemId)] = { name = name, quality = tonumber(quality) }
      end
    end
  end)
  events:SetScript("OnUpdate", function()
    local p = pending
    if not p then
      return
    end
    if p.ready and not shortfall(p.recipe, p.times) then
      pending = nil
      doTradeSkill(p.index, p.repeatCount)
    elseif GetTime() - p.at > 5 then
      pending = nil
      UIErrorsFrame:AddMessage("Material storage could not move the reagents into your bags.", 1, 0.1, 0.1)
    end
  end)
  addTradeSkillButton()
  send("LIST")
end
)lua";

void HandleAddonRequest(Player* player, std::string_view request)
{
    ChatHandler handler(player->GetSession());
    if (request == "LIST")
        PushContents(player);
    else if (request == "DEPOSIT")
        Deposit(player, &handler);
    else if (request.substr(0, 8) == "RECIPES ")
    {
        std::string const args(request.substr(8));
        uint32 skill = 0;
        if (std::sscanf(args.c_str(), "%u", &skill) == 1)
            PushRecipes(player, skill);
    }
    else if (request.substr(0, 8) == "PREPARE ")
    {
        std::string const args(request.substr(8));
        uint32 spellId = 0;
        uint32 times = 1;
        if (std::sscanf(args.c_str(), "%u %u", &spellId, &times) >= 1)
        {
            Prepare(player, spellId, times);
            SendAddon(player, Acore::StringFormat("READY {}", spellId));
        }
    }

    else if (request.substr(0, 9) == "WITHDRAW ")
    {
        std::string const args(request.substr(9));
        uint32 itemId = 0;
        uint32 count = 0;
        if (std::sscanf(args.c_str(), "%u %u", &itemId, &count) >= 1)
            if (ItemTemplate const* proto = sObjectMgr->GetItemTemplate(itemId))
                Withdraw(player, &handler, proto, count);
    }
}
}

class CoAMaterialStorageWorld final : public WorldScript
{
public:
    CoAMaterialStorageWorld() : WorldScript("coa_material_storage_world",
        {WORLDHOOK_ON_AFTER_CONFIG_LOAD, WORLDHOOK_ON_STARTUP}) { }

    void OnAfterConfigLoad(bool) override
    {
        std::vector<uint32> subclasses = ParseSubclasses(
            sConfigMgr->GetOption<std::string>("CoA.MaterialStorage.Subclasses", DefaultSubclasses));
        {
            std::unique_lock<std::shared_mutex> guard(SubclassLock);
            Subclasses = std::move(subclasses);
        }
        Enabled = sConfigMgr->GetOption<bool>("CoA.MaterialStorage.Enable", true);
    }

    void OnStartup() override
    {
        if (Enabled)
            GetProfessionIndex();
    }
};

class CoAMaterialStoragePlayer final : public PlayerScript
{
public:
    CoAMaterialStoragePlayer()
        : PlayerScript("coa_material_storage_player",
            {PLAYERHOOK_ON_LOGIN, PLAYERHOOK_ON_LOGOUT, PLAYERHOOK_CAN_PLAYER_USE_PRIVATE_CHAT})
    {
    }

    void OnPlayerLogin(Player* player) override
    {
        if (!player->GetSession() || player->GetSession()->IsBot())
            return;
        Acquire(AccountOf(player));
        if (!Enabled)
            return;
        ObjectGuid const guid = player->GetGUID();
        player->m_Events.AddEventAtOffset([guid]()
        {
            Player* player = ObjectAccessor::FindPlayer(guid);
            if (player && player->IsInWorld())
                RunAscensionClientLua(player, {LuaRequirementType, LuaRequirementRow, LuaToken, ClientLua});
        }, LoginLuaDelay);
    }

    void OnPlayerLogout(Player* player) override
    {
        if (!player->GetSession() || player->GetSession()->IsBot())
            return;
        Release(AccountOf(player));
    }

    bool OnPlayerCanUseChat(Player* player, uint32 type, uint32 language, std::string& message,
        Player* receiver) override
    {
        if (type != CHAT_MSG_WHISPER || language != LANG_ADDON || receiver != player)
            return true;
        std::string_view const prefix = AddonPrefix;
        if (message.size() <= prefix.size() || message.compare(0, prefix.size(), prefix) != 0 ||
            message[prefix.size()] != '\t')
            return true;
        if (UsesStore(player) && IsLoaded(AccountOf(player)))
            HandleAddonRequest(player, std::string_view(message).substr(prefix.size() + 1));
        return false;
    }
};

class CoAMaterialStorageCommands final : public CommandScript
{
public:
    CoAMaterialStorageCommands() : CommandScript("coa_material_storage_commands") { }

    ChatCommandTable GetCommands() const override
    {
        static ChatCommandTable materialsTable =
        {
            { "", HandleList, SEC_PLAYER, Console::No },
            { "deposit", HandleDeposit, SEC_PLAYER, Console::No },
            { "withdraw", HandleWithdraw, SEC_PLAYER, Console::No },
            { "prepare", HandlePrepare, SEC_PLAYER, Console::No },
        };
        static ChatCommandTable commandTable =
        {
            { "materials", materialsTable },
        };
        return commandTable;
    }

    static bool HandleList(ChatHandler* handler)
    {
        Player* player = nullptr;
        if (Ready(handler, player))
            List(player, handler);
        return true;
    }

    static bool HandleDeposit(ChatHandler* handler)
    {
        Player* player = nullptr;
        if (Ready(handler, player))
            Deposit(player, handler);
        return true;
    }

    static bool HandleWithdraw(ChatHandler* handler, ItemTemplate const* proto, Optional<uint32> count)
    {
        Player* player = nullptr;
        if (Ready(handler, player))
            Withdraw(player, handler, proto, count.value_or(0));
        return true;
    }

    static bool HandlePrepare(ChatHandler* handler, uint32 spellId, Optional<uint32> times)
    {
        Player* player = nullptr;
        if (Ready(handler, player))
            handler->PSendSysMessage("Moved {} reagents from material storage into your bags.",
                Prepare(player, spellId, times.value_or(1)));
        return true;
    }
};

void AddSC_CoAMaterialStorage()
{
    new CoAMaterialStorageWorld();
    new CoAMaterialStoragePlayer();
    new CoAMaterialStorageCommands();
}
