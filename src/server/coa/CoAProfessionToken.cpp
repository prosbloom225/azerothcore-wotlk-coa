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
#include "LootMgr.h"
#include "Map.h"
#include "ItemScript.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "Spell.h"
#include "SpellMgr.h"
#include "WorldSession.h"
#include <array>
#include <cstdint>
#include <string>

namespace ProfessionToken
{
namespace
{
constexpr std::array<Rune, 20> Runes = {{
    { 7800165, 65 }, { 7800168, 68 }, { 7800172, 72 }, { 7800175, 75 },
    { 7800210, 71 }, { 7800211, 75 }, { 7800212, 78 }, { 7800213, 82 },
    { 7800220, 78 }, { 7800221, 82 }, { 7800222, 86 }, { 7800223, 90 },
    { 7800230, 88 }, { 7800231, 92 }, { 7800232, 97 }, { 7800233, 101 },
    { 7800240, 90 }, { 7800241, 94 }, { 7800242, 99 }, { 7800243, 103 }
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
    if (!IsEligibleEntry(entry))
        return;
    std::string const line = RuneLine(entry);
    description += description.size() > TagEnd(description) ? "\n" + line : line;
}

SpellCastResult Apply(Player* player, Item* rune, Item* target)
{
    if (!player || !rune || !target || rune == target)
        return SPELL_FAILED_BAD_TARGETS;

    Rune const* selected = FindRune(rune->GetEntry());
    if (!selected || !IsEligibleCraft(target) || target->GetOwner() != player || target->IsInTrade())
        return SPELL_FAILED_BAD_TARGETS;

    if (target->IsNotEmptyBag())
    {
        player->SendEquipError(EQUIP_ERR_CAN_ONLY_DO_WITH_EMPTY_BAGS, target, nullptr);
        return SPELL_FAILED_DONT_REPORT;
    }

    if (target->GetTemplate()->ItemLevel >= selected->TargetLevel)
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
}
