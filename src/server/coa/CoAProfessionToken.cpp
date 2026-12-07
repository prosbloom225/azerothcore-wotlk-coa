/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */

#include "AscensionClientSpellPatches.h"
#include "AscensionItemScaling.h"
#include "AscensionUpgradeKits.h"
#include "CoAItemReplacement.h"
#include "CoAProfessionRescale.h"
#include "CoAProfessionToken.h"
#include "Chat.h"
#include "Item.h"
#include "ItemScript.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "Spell.h"
#include "SpellMgr.h"
#include "WorldSession.h"
#include <array>
#include <cstdint>

namespace ProfessionToken
{
namespace
{
constexpr std::array<Rune, 4> Runes = {{
    { 7800165, 65 },
    { 7800168, 68 },
    { 7800172, 72 },
    { 7800175, 75 }
}};
constexpr std::uint32_t RuneQuality = ITEM_QUALITY_EPIC;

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

bool IsEligibleCraft(Item const* item)
{
    if (!item)
        return false;
    ItemTemplate const* base = sObjectMgr->GetItemTemplate(CraftedBase(item->GetEntry()));
    return base && ProfessionRescale::OwnsItem(base->ItemId) && Gear(*base);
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
        RuneQuality);
    ItemTemplate const* upgraded = entry ? sObjectMgr->GetItemTemplate(entry) : nullptr;
    if (!upgraded)
    {
        Message(player, "The rune cannot reshape this item.");
        return SPELL_FAILED_DONT_REPORT;
    }

    if (SpellCastResult const equipped = CheckEquipped(player, target, *upgraded); equipped != SPELL_CAST_OK)
        return equipped;

    if (!ItemReplacement::Replace(player, target, entry, ItemReplacement::SuffixFactor::Regenerate))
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

void AddSC_CoAProfessionToken()
{
    Ascension::ClientSpellPatches::Instance().Register(RuneUseSpell);
    for (ProfessionToken::Rune const& rune : ProfessionToken::Runes)
        Ascension::ClientItemPatches::Instance().Register(rune.Entry);
    new item_coa_profession_rune();
}
