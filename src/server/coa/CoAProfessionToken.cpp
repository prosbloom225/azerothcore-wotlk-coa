/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */

#include "AscensionClientSpellPatches.h"
#include "AscensionItemDescription.h"
#include "AscensionItemScaling.h"
#include "AscensionUpgradeKits.h"
#include "CoAItemReplacement.h"
#include "CoAProfessionRescale.h"
#include "CoAProfessionToken.h"
#include "CoAZoneScaling.h"
#include "Chat.h"
#include "Item.h"
#include "ItemEnchantmentMgr.h"
#include "LootMgr.h"
#include "Map.h"
#include "ItemScript.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "PlayerScript.h"
#include "ScriptMgr.h"
#include "Spell.h"
#include "SpellMgr.h"
#include "StringFormat.h"
#include "WorldPacket.h"
#include "WorldSession.h"
#include <array>
#include <charconv>
#include <cstdint>
#include <string>
#include <string_view>

namespace ProfessionToken
{
namespace
{
constexpr std::array<Rune, 20> Runes = {{
    { 7800165, 65 }, { 7800168, 70 }, { 7800172, 74 }, { 7800175, 79 },
    { 7800210, 71 }, { 7800211, 76 }, { 7800212, 80 }, { 7800213, 85 },
    { 7800220, 78 }, { 7800221, 83 }, { 7800222, 87 }, { 7800223, 92 },
    { 7800230, 88 }, { 7800231, 93 }, { 7800232, 97 }, { 7800233, 102 },
    { 7800240, 90 }, { 7800241, 95 }, { 7800242, 99 }, { 7800243, 104 }
}};
constexpr std::uint32_t DifficultyCount = 4;

struct SingleSpawnRaid
{
    std::uint32_t MapId;
    std::uint32_t NormalRune;
};
constexpr std::array<SingleSpawnRaid, 3> SingleSpawnRaids = {{
    { 531, 7800220 },
    { 533, 7800230 },
    { 532, 7800240 }
}};

bool Gear(ItemTemplate const& item)
{
    return (item.Class == ITEM_CLASS_ARMOR || item.Class == ITEM_CLASS_WEAPON)
        && item.InventoryType != INVTYPE_NON_EQUIP && item.InventoryType != INVTYPE_BAG
        && item.InventoryType != INVTYPE_BODY && item.InventoryType != INVTYPE_TABARD;
}

void Message(Player* player, char const* text)
{
    if (player && player->GetSession())
        ChatHandler(player->GetSession()).SendSysMessage(text);
}

SpellCastResult CheckEquipped(Player* player, Item const* target, ItemTemplate const& upgraded)
{
    if (!target->IsEquipped())
        return SPELL_CAST_OK;
    if (player->CanUseItem(&upgraded) != EQUIP_ERR_OK)
        return SPELL_FAILED_BAD_TARGETS;
    if (player->IsInCombat() && !upgraded.CanChangeEquipStateInCombat())
        return SPELL_FAILED_AFFECTING_COMBAT;
    return SPELL_CAST_OK;
}

std::string RuneLine(std::uint32_t entry)
{
    if (auto const record = ItemScaling::RuneRecordOf(entry))
        return "Reshaped by a profession rune to item level " + std::to_string(record->itemLevel) + ".";
    return "Can be reshaped by a profession rune.";
}

std::size_t TagEnd(std::string const& description)
{
    if (description.empty() || description.front() != '@')
        return 0;
    std::size_t const close = description.find('@', 1);
    return close == std::string::npos ? 0 : close + 1;
}
}

std::uint32_t DifficultyRune(std::uint32_t mapId, std::uint32_t itemId, std::uint32_t spawnMode)
{
    if (spawnMode >= DifficultyCount)
        return itemId;
    for (SingleSpawnRaid const& raid : SingleSpawnRaids)
        if (raid.MapId == mapId && raid.NormalRune == itemId)
            return itemId + spawnMode;
    return itemId;
}

Rune const* FindRune(std::uint32_t entry)
{
    for (Rune const& rune : Runes)
        if (rune.Entry == entry)
            return &rune;
    return nullptr;
}

std::uint32_t CraftedBase(std::uint32_t entry)
{
    if (auto const record = ItemScaling::RuneRecordOf(entry))
        return record->baseEntry;
    if (std::uint32_t const base = UpgradeKits::CraftedBaseOf(entry))
        return base;
    return entry;
}

bool IsEligibleEntry(std::uint32_t entry)
{
    ItemTemplate const* base = sObjectMgr->GetItemTemplate(CraftedBase(entry));
    return base && (ProfessionRescale::OwnsItem(base->ItemId) || ZoneScaling::IsReputationItem(base->ItemId))
        && Gear(*base);
}

bool IsEligibleCraft(Item const* item)
{
    return item && IsEligibleEntry(item->GetEntry());
}

void AppendRuneLine(std::uint32_t entry, std::string& description)
{
    if (Rune const* rune = FindRune(entry))
    {
        description = description.substr(0, TagEnd(description)) + "Item Level " + std::to_string(rune->TargetLevel);
        return;
    }
    if (!IsEligibleEntry(entry))
        return;
    std::string const line = RuneLine(entry);
    description += description.size() > TagEnd(description) ? "\n" + line : line;
}

namespace
{
bool CanTarget(Player const* player, Item const* rune, Item const* target)
{
    return player && rune && target && rune != target && target->GetOwner() == player && !target->IsInTrade()
        && IsEligibleCraft(target);
}

bool RaisesLevel(ItemTemplate const& target, Rune const& rune)
{
    return target.ItemLevel < rune.TargetLevel;
}
}

SpellCastResult Apply(Player* player, Item* rune, Item* target)
{
    if (!CanTarget(player, rune, target))
        return SPELL_FAILED_BAD_TARGETS;

    Rune const* selected = FindRune(rune->GetEntry());
    if (!selected)
        return SPELL_FAILED_BAD_TARGETS;

    if (target->IsNotEmptyBag())
    {
        player->SendEquipError(EQUIP_ERR_CAN_ONLY_DO_WITH_EMPTY_BAGS, target, nullptr);
        return SPELL_FAILED_DONT_REPORT;
    }

    if (!RaisesLevel(*target->GetTemplate(), *selected))
    {
        Message(player, "The rune is spent only when it raises an item's level.");
        return SPELL_FAILED_DONT_REPORT;
    }

    std::uint32_t const entry = ItemScaling::AcquireRuneEntry(CraftedBase(target->GetEntry()), selected->TargetLevel,
        target->GetTemplate()->Quality);
    ItemTemplate const* upgraded = entry ? sObjectMgr->GetItemTemplate(entry) : nullptr;
    if (!upgraded)
    {
        Message(player, "The rune cannot reshape this item.");
        return SPELL_FAILED_DONT_REPORT;
    }

    if (SpellCastResult const equipped = CheckEquipped(player, target, *upgraded); equipped != SPELL_CAST_OK)
        return equipped;

    if (!ItemReplacement::Replace(player, target, entry, ItemReplacement::RandomStats::Rescale))
        return SPELL_FAILED_DONT_REPORT;

    uint32 count = 1;
    player->DestroyItemCount(rune, count, true);
    player->GetSession()->SendItemQuerySingleResponse(entry);
    Message(player, "The rune reshapes the item.");
    return SPELL_CAST_OK;
}
}

constexpr std::uint32_t RuneUseSpell = 9978111;

class item_coa_profession_rune : public ItemScript
{
public:
    item_coa_profession_rune() : ItemScript("item_coa_profession_rune") { }

    bool OnUse(Player* player, Item* item, SpellCastTargets const& targets) override
    {
        Item* target = targets.GetItemTarget();
        if (!target)
            target = player->GetItemByGuid(targets.GetItemTargetGUID());
        SpellCastResult const result = ProfessionToken::Apply(player, item, target);
        if (SpellInfo const* info = sSpellMgr->GetSpellInfo(RuneUseSpell))
            Spell::SendCastResult(player, info, 0, result == SPELL_CAST_OK ? SPELL_FAILED_DONT_REPORT : result);
        return true;
    }
};

namespace ProfessionToken
{
namespace
{
constexpr std::string_view PreviewPrefix = "CoARunePreview\t";

template<typename T>
bool ReadPreviewField(std::string_view& request, T& value)
{
    std::size_t const separator = request.find(' ');
    std::string_view const field = request.substr(0, separator);
    auto const result = std::from_chars(field.data(), field.data() + field.size(), value);
    request.remove_prefix(separator == std::string_view::npos ? request.size() : separator + 1);
    return result.ec == std::errc{} && result.ptr == field.data() + field.size();
}

Item* GetPreviewItem(Player* player, int32 bag, uint32 slot)
{
    if (!slot || slot > UINT8_MAX)
        return nullptr;

    if (bag == -2 && (slot <= EQUIPMENT_SLOT_END || (slot > BANK_SLOT_ITEM_START && slot <= BANK_SLOT_ITEM_END)))
        return player->GetItemByPos(INVENTORY_SLOT_BAG_0, uint8(slot - 1));
    if (bag == -1 && slot <= BANK_SLOT_ITEM_END - BANK_SLOT_ITEM_START)
        return player->GetItemByPos(INVENTORY_SLOT_BAG_0, uint8(BANK_SLOT_ITEM_START + slot - 1));
    if (bag == 0 && slot <= INVENTORY_SLOT_ITEM_END - INVENTORY_SLOT_ITEM_START)
        return player->GetItemByPos(INVENTORY_SLOT_BAG_0, uint8(INVENTORY_SLOT_ITEM_START + slot - 1));
    if (bag >= 1 && bag <= INVENTORY_SLOT_BAG_END - INVENTORY_SLOT_BAG_START)
        return player->GetItemByPos(uint8(INVENTORY_SLOT_BAG_START + bag - 1), uint8(slot - 1));
    if (bag >= 5 && bag < 5 + BANK_SLOT_BAG_END - BANK_SLOT_BAG_START)
        return player->GetItemByPos(uint8(BANK_SLOT_BAG_START + bag - 5), uint8(slot - 1));
    return nullptr;
}

void SendPreview(Player* player, std::string_view request)
{
    uint32 sequence;
    int32 runeBag;
    uint32 runeSlot;
    uint32 runeEntry;
    int32 targetBag;
    uint32 targetSlot;
    uint32 targetEntry;
    if (!ReadPreviewField(request, sequence) || !ReadPreviewField(request, runeBag)
        || !ReadPreviewField(request, runeSlot) || !ReadPreviewField(request, runeEntry)
        || !ReadPreviewField(request, targetBag) || !ReadPreviewField(request, targetSlot)
        || request.find(' ') != std::string_view::npos || !ReadPreviewField(request, targetEntry))
        return;

    if (runeBag < 0 || runeBag > 4)
        return;
    Item* rune = GetPreviewItem(player, runeBag, runeSlot);
    Item const* target = GetPreviewItem(player, targetBag, targetSlot);
    Rune const* selected = rune && rune->GetEntry() == runeEntry ? FindRune(runeEntry) : nullptr;
    if (!selected || !target || target->GetEntry() != targetEntry || rune->IsInTrade()
        || !CanTarget(player, rune, target) || target->IsNotEmptyBag() || player->CanUseItem(rune) != EQUIP_ERR_OK)
        return;

    ItemTemplate const& current = *target->GetTemplate();
    if (!RaisesLevel(current, *selected))
        return;

    uint32 const baseEntry = CraftedBase(current.ItemId);
    ItemTemplate const* base = sObjectMgr->GetItemTemplate(baseEntry);
    if (!base || base->ItemLevel >= selected->TargetLevel)
        return;

    uint32 const entry = ItemScaling::AcquireRuneEntry(baseEntry, selected->TargetLevel, current.Quality);
    ItemTemplate const* upgraded = entry ? sObjectMgr->GetItemTemplate(entry) : nullptr;
    if (!upgraded || CheckEquipped(player, target, *upgraded) != SPELL_CAST_OK)
        return;

    int32 const property = ItemScaling::RescaledRandomProperty(target->GetItemRandomPropertyId(), current, *upgraded);
    uint32 const suffixFactor = property < 0 ? GenerateEnchSuffixFactor(entry, true) : 0;
    std::string const reply = Acore::StringFormat("{}PREVIEW {} {} {} {} {}", PreviewPrefix, sequence,
        entry, property, suffixFactor, upgraded->ItemLevel);
    player->GetSession()->SendItemQuerySingleResponse(entry);
    WorldPacket response;
    ChatHandler::BuildChatPacket(response, CHAT_MSG_WHISPER, LANG_ADDON, player, player, reply);
    player->SendDirectMessage(&response);
}
}
}

class CoAProfessionRunePreview final : public PlayerScript
{
public:
    CoAProfessionRunePreview() : PlayerScript("coa_profession_rune_preview", { PLAYERHOOK_CAN_PLAYER_USE_PRIVATE_CHAT })
    {
    }

    bool OnPlayerCanUseChat(Player* player, uint32 type, uint32 language, std::string& message,
        Player* receiver) override
    {
        if (receiver != player || type != CHAT_MSG_WHISPER || language != LANG_ADDON
            || !message.starts_with(ProfessionToken::PreviewPrefix))
            return true;

        if (player->IsInWorld())
            ProfessionToken::SendPreview(player, std::string_view(message).substr(ProfessionToken::PreviewPrefix.size()));
        return false;
    }
};

class CoAProfessionRuneLoot final : public MiscScript
{
public:
    CoAProfessionRuneLoot() : MiscScript("CoAProfessionRuneLoot", { MISCHOOK_ON_AFTER_LOOT_TEMPLATE_PROCESS }) { }

    void OnAfterLootTemplateProcess(Loot* loot, LootTemplate const*, LootStore const& store, Player* owner, bool, bool,
        uint16) override
    {
        if (!loot || !owner || (&store != &LootTemplates_Creature && &store != &LootTemplates_Gameobject))
            return;

        Map* map = owner->FindMap();
        if (!map || !map->IsRaid() || map->IsScriptedPrivateInstance())
            return;

        for (LootItem& item : loot->items)
            item.itemid = ProfessionToken::DifficultyRune(map->GetId(), item.itemid, map->GetSpawnMode());
    }
};

void AddSC_CoAProfessionToken()
{
    AscensionItemDescription::Append = ProfessionToken::AppendRuneLine;
    Ascension::ClientSpellPatches::Instance().Register(RuneUseSpell);
    for (ProfessionToken::Rune const& rune : ProfessionToken::Runes)
        Ascension::ClientItemPatches::Instance().Register(rune.Entry);
    new item_coa_profession_rune();
    new CoAProfessionRuneLoot();
    new CoAProfessionRunePreview();
}
