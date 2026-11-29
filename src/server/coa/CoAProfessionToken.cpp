/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */

#include "AscensionClientSpellPatches.h"
#include "AscensionItemScaling.h"
#include "AscensionNativeItemScaling.h"
#include "CoAProfessionToken.h"
#include "Chat.h"
#include "CoAProfessionRescale.h"
#include "DatabaseEnv.h"
#include "ItemEnchantmentMgr.h"
#include "DBCStores.h"
#include "Item.h"
#include "ItemScript.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "Spell.h"
#include "SpellMgr.h"
#include "WorldSession.h"
#include "SharedDefines.h"
#include <array>
#include <cstdint>
#include <memory>
#include <mutex>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <utility>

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

std::mutex LevelsMutex;
std::unordered_map<std::uint32_t, std::uint32_t> Levels;

std::mutex TemplatesMutex;
std::unordered_map<std::uint64_t, std::unique_ptr<ItemTemplate>> Templates;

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

std::uint32_t LevelOf(std::uint32_t itemGuid)
{
    std::lock_guard lock(LevelsMutex);
    auto const found = Levels.find(itemGuid);
    return found == Levels.end() ? 0 : found->second;
}

void Persist(std::uint32_t guid, std::uint32_t entry, std::uint32_t level)
{
    CharacterDatabase.Execute(
        "REPLACE INTO `character_item_scaling` (`item_guid`, `item_entry`, `scaling_level`) "
        "VALUES ({}, {}, {})",
        guid, entry, level);
}

void AnswerQuery(Player* player, ItemTemplate const& proto)
{
    if (WorldSession* session = player ? player->GetSession() : nullptr)
        session->SendItemQuerySingleResponse(proto.ItemId);
}

void RefreshRandomAffix(Player* player, Item* item, ItemTemplate const* proto)
{
    int32 const randomProperty = item->GetItemRandomPropertyId();
    if (!randomProperty || !proto)
        return;

    bool const suffix = randomProperty < 0;
    int32 const pool = suffix ? proto->RandomSuffix : proto->RandomProperty;
    if (suffix)
    {
        std::vector<uint32> const candidates = GetItemEnchantModChoices(pool);
        int32 const current = -randomProperty;
        bool valid = std::find(candidates.begin(), candidates.end(), uint32(current)) != candidates.end();
        if (!valid)
        {
            for (uint32 candidate : candidates)
                if (sItemRandomSuffixStore.LookupEntry(candidate))
                {
                    item->SetItemRandomProperties(-int32(candidate));
                    break;
                }
        }
        item->UpdateItemSuffixFactor();
    }
    else
    {
        std::vector<uint32> const candidates = GetItemEnchantModChoices(pool);
        int32 const current = randomProperty;
        bool const valid = std::find(candidates.begin(), candidates.end(), uint32(current)) != candidates.end();
        if (!valid)
        {
            int32 replacement = 0;
            if (!HasItemEnchantTemplate(pool) && sItemRandomPropertiesStore.LookupEntry(pool))
                replacement = pool;
            else
                for (uint32 candidate : candidates)
                    if (sItemRandomPropertiesStore.LookupEntry(candidate))
                    {
                        replacement = int32(candidate);
                        break;
                    }
            if (replacement)
                item->SetItemRandomProperties(replacement);
        }
    }
    item->SetState(ITEM_CHANGED, player);
}

}

Rune const* FindRune(std::uint32_t entry)
{
    for (Rune const& rune : Runes)
        if (rune.Entry == entry)
            return &rune;
    return nullptr;
}

bool IsEligibleCraft(Item const* item)
{
    if (!item)
        return false;
    ItemTemplate const* proto = item->GetTemplate();
    return proto && ProfessionRescale::OwnsItem(proto->ItemId) && Gear(*proto);
}

std::uint32_t CurrentLevel(Item const* item)
{
    if (!item)
        return 0;
    std::uint32_t const stored = LevelOf(item->GetGUID().GetCounter());
    if (stored)
        return stored;
    ItemTemplate const* proto = item->GetTemplate();
    return proto ? proto->ItemLevel : 0;
}

void SetLevel(Item* item, std::uint32_t level)
{
    if (!item)
        return;

    Persist(item->GetGUID().GetCounter(), item->GetEntry(), level);
    std::lock_guard lock(LevelsMutex);
    Levels[item->GetGUID().GetCounter()] = level;
}

void LoadLevels()
{
    std::unordered_set<std::uint32_t> budgeted;
    if (QueryResult result = WorldDatabase.Query("SELECT `entry` FROM `coa_profession_item_budget`"))
    {
        do
            budgeted.insert(result->Fetch()[0].Get<std::uint32_t>());
        while (result->NextRow());
    }

    std::unordered_map<std::uint32_t, std::uint32_t> loaded;
    if (!budgeted.empty())
        if (QueryResult result = CharacterDatabase.Query(
            "SELECT `item_guid`, `item_entry`, `scaling_level` FROM `character_item_scaling`"))
        {
            do
            {
                Field const* fields = result->Fetch();
                if (budgeted.contains(fields[1].Get<std::uint32_t>()))
                    loaded[fields[0].Get<std::uint32_t>()] = fields[2].Get<std::uint32_t>();
            } while (result->NextRow());
        }

    std::unordered_map<std::uint64_t, std::unique_ptr<ItemTemplate>> templates;
    for (auto const& [guid, level] : loaded)
        templates[(std::uint64_t(guid) << 8) | level] = nullptr;

    std::lock_guard levels(LevelsMutex);
    std::lock_guard cache(TemplatesMutex);
    Levels = std::move(loaded);
    Templates = std::move(templates);
}

ItemTemplate const* Derived(Item const* item)
{
    if (!item)
        return nullptr;
    ItemTemplate const* proto = item->GetTemplate();
    std::uint32_t const level = CurrentLevel(item);
    if (!proto || level <= proto->ItemLevel)
        return nullptr;

    std::uint64_t const key = (std::uint64_t(item->GetGUID().GetCounter()) << 8) | level;
    std::lock_guard lock(TemplatesMutex);
    auto [derived, inserted] = Templates.try_emplace(key);
    if (inserted)
        derived->second = ItemScaling::DeriveTemplate(proto->ItemId, *proto, level, RuneQuality);
    return derived->second ? derived->second.get() : nullptr;
}

ItemTemplate const* DerivedForQuery(std::uint32_t entry, std::uint32_t level)
{
    ItemTemplate const* proto = sObjectMgr->GetItemTemplate(entry);
    if (!proto || level <= proto->ItemLevel)
        return nullptr;

    std::uint64_t const key = (std::uint64_t(1) << 32) | (std::uint64_t(entry) << 8) | level;
    std::lock_guard lock(TemplatesMutex);
    auto [derived, inserted] = Templates.try_emplace(key);
    if (inserted)
        derived->second = ItemScaling::DeriveTemplate(entry, *proto, level, RuneQuality);
    return derived->second ? derived->second.get() : nullptr;
}

bool Apply(Player* player, Item* rune, Item* target)
{
    if (!player || !rune || !target || rune == target)
        return false;

    Rune const* selected = FindRune(rune->GetEntry());
    if (!selected || !IsEligibleCraft(target) || target->GetOwner() != player)
        return false;

    if (CurrentLevel(target) >= selected->TargetLevel)
    {
        Message(player, "The rune is spent only when it raises an item's level.");
        return false;
    }

    ItemTemplate const* proto = target->GetTemplate();
    std::uint64_t const key = (std::uint64_t(target->GetGUID().GetCounter()) << 8) | selected->TargetLevel;
    {
        std::lock_guard lock(TemplatesMutex);
        auto [derived, inserted] = Templates.try_emplace(key);
        if (inserted)
            derived->second = ItemScaling::DeriveTemplate(proto->ItemId, *proto, selected->TargetLevel, RuneQuality);
        if (!derived->second)
        {
            Templates.erase(key);
            Message(player, "The rune cannot reshape this item.");
            return false;
        }
    }

    SetLevel(target, selected->TargetLevel);
    RefreshRandomAffix(player, target, Derived(target));
    NativeItemScaling::AnnounceLevel(player, target);

    if (target->IsEquipped())
    {
        player->_ApplyItemMods(target, target->GetSlot(), false);
        player->_ApplyItemMods(target, target->GetSlot(), true);
    }

    target->SendUpdateToPlayer(player);

    uint32 count = 1;
    player->DestroyItemCount(rune, count, true);
    AnswerQuery(player, *proto);
    Message(player, "The rune reshapes the item.");
    return true;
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
        bool const eligible = ProfessionToken::IsEligibleCraft(target) && target->GetOwner() == player;
        bool const applied = ProfessionToken::Apply(player, item, target);
        if (SpellInfo const* info = sSpellMgr->GetSpellInfo(RuneUseSpell))
            Spell::SendCastResult(player, info, 0,
                applied || eligible ? SPELL_FAILED_DONT_REPORT : SPELL_FAILED_BAD_TARGETS);
        return true;
    }
};

class profession_token_levels : public WorldScript
{
public:
    profession_token_levels() : WorldScript("profession_token_levels",
        { WORLDHOOK_ON_STARTUP, WORLDHOOK_ON_AFTER_CONFIG_LOAD }) { }

    void OnStartup() override
    {
        ProfessionToken::LoadLevels();
    }
};

void AddSC_CoAProfessionToken()
{
    Ascension::ClientSpellPatches::Instance().Register(RuneUseSpell);
    for (ProfessionToken::Rune const& rune : ProfessionToken::Runes)
        Ascension::ClientItemPatches::Instance().Register(rune.Entry);
    new item_coa_profession_rune();
    new profession_token_levels();
}
