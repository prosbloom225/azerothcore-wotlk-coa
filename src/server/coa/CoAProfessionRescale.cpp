/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */
#include "CoAProfessionRescale.h"
#include "AscensionItemScaling.h"
#include "CoAProfessionRescaleData.h"
#include "CoAProfessionRescaleEnchantmentValue.h"
#include "CoAProfessionRescaleRemainingData.h"
#include "CoAProfessionRescaleWrathData.h"
#include "DBCStores.h"
#include "AuctionHouseMgr.h"
#include "Item.h"
#include "Log.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "PlayerScript.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "WorldSession.h"
#include <map>
#include <set>
#include <utility>

namespace
{
std::map<std::uint32_t, ProfessionRescale::Budget> Items;
std::map<std::pair<std::uint32_t, std::int32_t>, std::int32_t> PropertyMappings;
constexpr char PendingSaveKey[] = "CoA.ProfessionRescale.PendingSave";
struct PendingSave : DataMap::Base { };

void NormalizeAuctions()
{
    for (AuctionHouseId house : {AuctionHouseId::Alliance, AuctionHouseId::Horde, AuctionHouseId::Neutral})
        if (AuctionHouseObject* auctions = sAuctionMgr->GetAuctionsMapByHouseId(house))
            for (auto const& [id, auction] : auctions->GetAuctions())
                ProfessionRescale::NormalizeProperty(sAuctionMgr->GetAItem(auction->item_guid));
}

void RefreshTemplates(Player* player)
{
    WorldSession* session = player->GetSession();
    if (!session || session->IsBot() || Items.empty())
        return;
    for (std::uint32_t entry : ProfessionRescale::RefreshEntries)
        session->SendItemQuerySingleResponse(entry);
    for (std::uint32_t entry : ProfessionRescale::RemainingTbc::RefreshEntries)
        session->SendItemQuerySingleResponse(entry);
    for (std::uint32_t entry : ProfessionRescale::Wrath::RefreshEntries)
        session->SendItemQuerySingleResponse(entry);
}

std::size_t CapEnchantmentRequirements()
{
    std::size_t capped = 0;
    for (std::uint32_t id : ProfessionRescale::Wrath::EnchantmentRequirements)
        if (SpellItemEnchantmentEntry const* enchantment = sSpellItemEnchantmentStore.LookupEntry(id))
            if (enchantment->requiredLevel > 60)
            {
                const_cast<SpellItemEnchantmentEntry*>(enchantment)->requiredLevel = 60;
                ++capped;
            }
    return capped;
}

std::size_t KeepEnchantmentSpellsAtTopLevel()
{
    std::set<std::uint32_t> spells;
    for (std::uint32_t id : ProfessionRescale::Wrath::EnchantmentRequirements)
        if (SpellItemEnchantmentEntry const* enchantment = sSpellItemEnchantmentStore.LookupEntry(id))
            for (std::size_t effect = 0; effect < MAX_SPELL_ITEM_ENCHANTMENT_EFFECTS; ++effect)
                if (ProfessionRescale::CastsSpell(enchantment->type[effect]) && enchantment->spellid[effect])
                    spells.insert(enchantment->spellid[effect]);

    std::size_t raised = 0;
    for (std::uint32_t id : spells)
    {
        SpellInfo* spell = const_cast<SpellInfo*>(sSpellMgr->GetSpellInfo(id));
        if (!spell)
            continue;
        ProfessionRescale::LevelScaledSpell const levels{ spell->BaseLevel, spell->SpellLevel, spell->MaxLevel };
        bool changed = false;
        for (SpellEffectInfo& effect : spell->Effects)
            if (std::optional<std::int32_t> top =
                ProfessionRescale::TopLevelBasePoints(levels, effect.BasePoints, effect.RealPointsPerLevel))
            {
                effect.BasePoints = *top;
                effect.RealPointsPerLevel = 0.0f;
                changed = true;
            }
        raised += changed ? 1 : 0;
    }
    return raised;
}

class ProfessionClientItems final : public PlayerScript
{
public:
    ProfessionClientItems() : PlayerScript("ProfessionClientItems", { PLAYERHOOK_ON_LOGIN }) { }

    void OnPlayerLogin(Player* player) override
    {
        RefreshTemplates(player);
    }
};
}

void ProfessionRescale::Load()
{
    Items.clear();
    PropertyMappings.clear();
    auto loadBudgets = [](auto const& budgets)
    {
        for (Budget const& row : budgets)
        {
            ItemTemplate const* item = sObjectMgr->GetItemTemplate(row.entry);
            if (!item || item->ItemLevel != row.level || item->RequiredLevel > 60 ||
                item->RandomProperty != row.propertyPool)
                continue;
            Items.emplace(row.entry, row);
        }
    };
    loadBudgets(Budgets);
    loadBudgets(RemainingTbc::Budgets);
    std::size_t const tbcItems = Items.size();
    loadBudgets(Wrath::Budgets);
    bool const wrathLoaded = Items.size() > tbcItems;
    std::size_t const enchantments = wrathLoaded ? CapEnchantmentRequirements() : 0;
    std::size_t const enchantmentSpells = wrathLoaded ? KeepEnchantmentSpellsAtTopLevel() : 0;

    std::set<std::uint32_t> activePools;
    for (auto const& [entry, budget] : Items)
        if (budget.propertyPool)
            activePools.insert(budget.propertyPool);

    auto loadProperty = [](std::uint32_t pool, Property const& row)
    {
        if (!sItemRandomPropertiesStore.LookupEntry(row.scaled))
        {
            LOG_ERROR("server.loading", "Missing profession item property {} for pool {}", row.scaled, pool);
            return;
        }
        PropertyMappings.emplace(std::make_pair(pool, row.original), row.scaled);
    };
    for (Property const& row : ProfessionRescale::Properties)
        if (auto const item = Items.find(row.entry); item != Items.end())
            loadProperty(item->second.propertyPool, row);
    for (Property const& row : RemainingTbc::Properties)
        if (activePools.count(row.entry))
            loadProperty(row.entry, row);
    for (Property const& row : Wrath::Properties)
        if (activePools.count(row.entry))
            loadProperty(row.entry, row);
    NormalizeAuctions();
    LOG_INFO("server.loading", "Loaded {} fixed profession item budgets, {} affix mappings, {} level-60 "
        "enchantment requirements and {} enchantment spells at their top-level value", Items.size(),
        PropertyMappings.size(), enchantments, enchantmentSpells);
}

bool ProfessionRescale::OwnsItem(std::uint32_t entry)
{
    return Items.count(entry) != 0;
}

std::optional<std::uint32_t> ProfessionRescale::ItemPower(std::uint32_t entry, bool pvp)
{
    if (auto const rune = ItemScaling::RuneRecordOf(entry))
        entry = rune->baseEntry;
    auto const row = Items.find(entry);
    return row == Items.end() ? std::nullopt :
        std::optional<std::uint32_t>(pvp ? row->second.pvp : row->second.pve);
}

void ProfessionRescale::NormalizeProperty(Item* item)
{
    if (!item)
        return;
    auto const budget = Items.find(item->GetEntry());
    if (budget == Items.end())
        return;
    auto const property = PropertyMappings.find({budget->second.propertyPool, item->GetItemRandomPropertyId()});
    if (property != PropertyMappings.end() && property->second != item->GetItemRandomPropertyId())
    {
        item->SetItemRandomProperties(property->second);
        item->CustomData.GetDefault<PendingSave>(PendingSaveKey);
    }
    if (item->CustomData.Get<PendingSave>(PendingSaveKey))
        if (Player* owner = item->GetOwner(); owner && owner->IsInWorld())
        {
            item->SetState(ITEM_CHANGED, owner);
            item->CustomData.Erase(PendingSaveKey);
        }
}

void AddSC_CoAProfessionRescale()
{
    new ProfessionClientItems();
}
