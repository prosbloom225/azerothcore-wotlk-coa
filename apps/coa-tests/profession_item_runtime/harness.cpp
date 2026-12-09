#include "CoAProfessionRescale.h"
#include "CoAProfessionRescaleData.h"
#include "CoAProfessionRescaleRemainingData.h"
#include "CoAProfessionRescaleWrathData.h"
#include "CoAProfessionRescaleEnchantmentValue.h"
#include "DataMap.h"
#include <cassert>
#include <algorithm>
#include <array>
#include <atomic>
#include <mutex>
#include <set>
#include <vector>
#include <map>
#include <utility>

using uint32 = std::uint32_t;
struct ItemTemplate { uint32 ItemLevel, RequiredLevel, RandomProperty; uint32 ItemId = 0; };
struct ObjectMgr
{
    std::map<uint32, ItemTemplate> items;
    ItemTemplate const* GetItemTemplate(uint32 id) const
    {
        auto item = items.find(id);
        return item == items.end() ? nullptr : &item->second;
    }
} objects;
auto* sObjectMgr = &objects;
struct ItemRandomPropertiesEntry { };
struct Store
{
    std::map<uint32, ItemRandomPropertiesEntry> rows;
    ItemRandomPropertiesEntry const* LookupEntry(uint32 id) const
    {
        auto row = rows.find(id);
        return row == rows.end() ? nullptr : &row->second;
    }
} sItemRandomPropertiesStore;
constexpr std::size_t MAX_SPELL_ITEM_ENCHANTMENT_EFFECTS = 3;
struct SpellItemEnchantmentEntry
{
    uint32 requiredLevel;
    uint32 type[MAX_SPELL_ITEM_ENCHANTMENT_EFFECTS]{};
    uint32 spellid[MAX_SPELL_ITEM_ENCHANTMENT_EFFECTS]{};
};
struct EnchantmentStore
{
    std::map<uint32, SpellItemEnchantmentEntry> rows;
    SpellItemEnchantmentEntry const* LookupEntry(uint32 id) const
    {
        auto row = rows.find(id);
        return row == rows.end() ? nullptr : &row->second;
    }
} sSpellItemEnchantmentStore;
struct SpellEffectInfo { std::int32_t BasePoints; float RealPointsPerLevel; };
struct SpellInfo { uint32 BaseLevel, SpellLevel, MaxLevel; std::array<SpellEffectInfo, 3> Effects; };
struct SpellMgr
{
    std::map<uint32, SpellInfo> spells;
    SpellInfo const* GetSpellInfo(uint32 id) const
    {
        auto spell = spells.find(id);
        return spell == spells.end() ? nullptr : &spell->second;
    }
} spellStore;
auto* sSpellMgr = &spellStore;
struct WorldSession
{
    bool bot = false;
    std::set<uint32> queries;
    bool IsBot() const { return bot; }
    void SendItemQuerySingleResponse(uint32 entry) { queries.insert(entry); }
};
struct Item;
struct MailItemInfo { uint32 item_guid; };
struct Mail { std::vector<MailItemInfo> items; };
struct Player
{
    std::vector<Mail*> mails;
    std::map<uint32, Item*> mailItems;
    auto const& GetMails() const { return mails; }
    Item* GetMItem(uint32 id) { return mailItems.at(id); }
    WorldSession* session = nullptr;
    WorldSession* GetSession() const { return session; }
    bool inWorld = false;
    bool IsInWorld() const { return inWorld; }
    uint32 getClass() const { return 5; }
};
constexpr int ITEM_CHANGED = 1;
struct Item
{
    uint32 entry;
    std::int32_t property;
    uint32 writes = 0, saves = 0;
    Player* owner = nullptr;
    DataMap CustomData;
    uint32 GetEntry() const { return entry; }
    std::int32_t GetItemRandomPropertyId() const { return property; }
    void SetItemRandomProperties(std::int32_t value) { property = value; ++writes; }
    Player* GetOwner() const { return owner; }
    void SetState(int state, Player*) { assert(state == ITEM_CHANGED); ++saves; }
};
std::map<uint32, ProfessionRescale::Budget> Items;
std::map<std::pair<uint32, std::int32_t>, std::int32_t> PropertyMappings;
constexpr char PendingSaveKey[] = "CoA.ProfessionRescale.PendingSave";
struct PendingSave : DataMap::Base { };
template <typename... Args>
void DiscardLog(Args const&...) { }
#define LOG_ERROR(...) DiscardLog(__VA_ARGS__)
#define LOG_INFO(...) DiscardLog(__VA_ARGS__)
enum class AuctionHouseId { Alliance, Horde, Neutral };
struct AuctionEntry { uint32 item_guid; };
struct AuctionHouseObject
{
    std::map<uint32, AuctionEntry*> entries;
    auto const& GetAuctions() const { return entries; }
};
struct AuctionMgr
{
    std::map<AuctionHouseId, AuctionHouseObject> houses;
    std::map<uint32, Item*> items;
    AuctionHouseObject* GetAuctionsMapByHouseId(AuctionHouseId house) { return &houses[house]; }
    Item* GetAItem(uint32 guid) { return items.at(guid); }
} auctions;
auto* sAuctionMgr = &auctions;
namespace ItemScaling
{
struct RuneRecord { uint32 baseEntry; };
std::optional<RuneRecord> RuneRecordOf(uint32) { return std::nullopt; }
}

// ACTUAL_AUCTIONS
// ACTUAL_CAP
// ACTUAL_TOP_LEVEL
// ACTUAL_LOAD
// ACTUAL_OWNS
// ACTUAL_POWER
// ACTUAL_NORMALIZE
std::atomic<bool> rebornArmor{true};
std::mutex templatesMutex;
std::map<ItemTemplate const*, uint32> scaledRebornArmor;
namespace ItemLadder { bool WearsRebornArmor(uint32) { return true; } }
uint32 AuthoredRebornArmor(ItemTemplate const&) { return 517; }
// ACTUAL_ARMOR
// ACTUAL_REFRESH
bool IsBot(Player const* player) { return !player->session || player->session->IsBot(); }
uint32 mailPreviewProperty = 0;
void SendLevel(Player*, Item const* item) { mailPreviewProperty = item->property; }
// ACTUAL_MAIL

int main()
{
    WorldSession session;
    Player visitor;
    visitor.session = &session;
    RefreshTemplates(&visitor);
    assert(session.queries.empty());
    ProfessionRescale::Load();
    assert(Items.empty() && PropertyMappings.empty());
    for (auto const& row : ProfessionRescale::Budgets)
        objects.items[row.entry] = {row.level, 60, row.propertyPool};
    for (auto const& row : ProfessionRescale::Properties)
        sItemRandomPropertiesStore.rows[row.scaled] = {};
    for (auto const& row : ProfessionRescale::RemainingTbc::Budgets)
        objects.items[row.entry] = {row.level, 60, row.propertyPool};
    for (auto const& row : ProfessionRescale::RemainingTbc::Properties)
        sItemRandomPropertiesStore.rows[row.scaled] = {};
    for (uint32 id : ProfessionRescale::Wrath::EnchantmentRequirements)
        sSpellItemEnchantmentStore.rows[id] = {70};
    constexpr uint32 Assault = 3839, AssaultAttackPower = 80530, CappedScaling = 900001, OutsideSpell = 900002;
    sSpellItemEnchantmentStore.rows[1] = {70, {3, 0, 0}, {OutsideSpell, 0, 0}};
    sSpellItemEnchantmentStore.rows[Assault] = {70, {3, 0, 0}, {AssaultAttackPower, 0, 0}};
    sSpellItemEnchantmentStore.rows[3840] = {70, {1, 7, 5}, {CappedScaling, 0, OutsideSpell}};
    spellStore.spells[AssaultAttackPower] = {70, 70, 80, {{{23, 1.6f}, {-1, 0.0f}, {-1, 0.0f}}}};
    spellStore.spells[CappedScaling] = {50, 50, 60, {{{10, 2.0f}, {0, 0.0f}, {0, 0.0f}}}};
    spellStore.spells[OutsideSpell] = {70, 70, 80, {{{5, 1.0f}, {0, 0.0f}, {0, 0.0f}}}};
    ProfessionRescale::Load();
    assert(Items.size() == 49 + ProfessionRescale::RemainingTbc::Budgets.size());
    assert(std::all_of(ProfessionRescale::Wrath::EnchantmentRequirements.begin(),
        ProfessionRescale::Wrath::EnchantmentRequirements.end(),
        [](uint32 id) { return sSpellItemEnchantmentStore.rows.at(id).requiredLevel == 70; }));
    assert(spellStore.spells.at(AssaultAttackPower).Effects[0].BasePoints == 23);
    for (auto const& row : ProfessionRescale::Wrath::Budgets)
        objects.items[row.entry] = {row.level, 60, row.propertyPool};
    for (auto const& row : ProfessionRescale::Wrath::Properties)
        sItemRandomPropertiesStore.rows[row.scaled] = {};
    ProfessionRescale::Load();
    assert(Items.size() == 49 + ProfessionRescale::RemainingTbc::Budgets.size() +
        ProfessionRescale::Wrath::Budgets.size());
    assert(PropertyMappings.size() == ProfessionRescale::Properties.size() +
        ProfessionRescale::RemainingTbc::Properties.size() + ProfessionRescale::Wrath::Properties.size());
    assert(std::all_of(ProfessionRescale::Wrath::EnchantmentRequirements.begin(),
        ProfessionRescale::Wrath::EnchantmentRequirements.end(),
        [](uint32 id) { return sSpellItemEnchantmentStore.rows.at(id).requiredLevel == 60; }));
    assert(sSpellItemEnchantmentStore.rows.at(1).requiredLevel == 70);
    auto const& assault = spellStore.spells.at(AssaultAttackPower).Effects;
    assert(assault[0].BasePoints == 39 && assault[0].RealPointsPerLevel == 0.0f);
    assert(assault[1].BasePoints == -1 && assault[2].BasePoints == -1);
    assert(spellStore.spells.at(CappedScaling).Effects[0].BasePoints == 10);
    assert(spellStore.spells.at(CappedScaling).Effects[0].RealPointsPerLevel == 2.0f);
    assert(spellStore.spells.at(OutsideSpell).Effects[0].BasePoints == 5);
    ProfessionRescale::Load();
    assert(spellStore.spells.at(AssaultAttackPower).Effects[0].BasePoints == 39);
    assert(ProfessionRescale::OwnsItem(ProfessionRescale::Wrath::Budgets.front().entry));
    RefreshTemplates(&visitor);
    assert(session.queries.size() == 298 + ProfessionRescale::RemainingTbc::RefreshEntries.size() +
        ProfessionRescale::Wrath::RefreshEntries.size());
    session.queries.clear();
    session.bot = true;
    RefreshTemplates(&visitor);
    assert(session.queries.empty());
    Player player;
    auto head = objects.items.at(24122);
    head.ItemId = 24122;
    assert(WornArmor(&player, &head, 295) == 295);
    head.ItemId = 999999;
    objects.items[999999] = head;
    assert(WornArmor(&player, &objects.items.at(999999), 295) == 517);
    for (auto const& row : ProfessionRescale::Budgets)
    {
        assert(ProfessionRescale::OwnsItem(row.entry));
        assert(ProfessionRescale::ItemPower(row.entry, false).value() == row.pve);
        assert(ProfessionRescale::ItemPower(row.entry, true).value() == row.pvp);
    }
    auto mapping = *std::find_if(ProfessionRescale::Properties.begin(), ProfessionRescale::Properties.end(),
        [](auto const& row) { return row.original != row.scaled; });
    Item stored{mapping.entry, static_cast<std::int32_t>(mapping.original), 0, 0, nullptr, {}};
    AuctionEntry auction{123};
    auctions.houses[AuctionHouseId::Alliance].entries[1] = &auction;
    auctions.items[123] = &stored;
    ProfessionRescale::Load();
    assert(stored.property == static_cast<std::int32_t>(mapping.scaled) && stored.saves == 0);
    stored.property = mapping.original;
    Mail mail{{{123}}};
    visitor.mails.push_back(&mail);
    visitor.mailItems[123] = &stored;
    session.bot = false;
    MailListed(&visitor);
    assert(stored.property == static_cast<std::int32_t>(mapping.scaled));
    assert(mailPreviewProperty == mapping.scaled);
    auctions.houses.clear();
    auctions.items.clear();
    assert(!ProfessionRescale::OwnsItem(40111) && !ProfessionRescale::ItemPower(40111, false));
    for (auto const& row : ProfessionRescale::Properties)
    {
        Player owner;
        Item item{row.entry, static_cast<std::int32_t>(row.original), 0, 0, &owner, {}};
        ProfessionRescale::NormalizeProperty(&item);
        assert(item.property == static_cast<std::int32_t>(row.scaled));
        assert(item.saves == 0);
        owner.inWorld = true;
        ProfessionRescale::NormalizeProperty(&item);
        assert(item.writes == (row.original != row.scaled ? 1u : 0u));
        assert(item.saves == (row.original != row.scaled ? 1u : 0u));
        ProfessionRescale::NormalizeProperty(&item);
        assert(item.writes == (row.original != row.scaled ? 1u : 0u));
        assert(item.saves == (row.original != row.scaled ? 1u : 0u));
    }
    auto const remainingMapping = ProfessionRescale::RemainingTbc::Properties.front();
    auto const remainingBudget = *std::find_if(ProfessionRescale::RemainingTbc::Budgets.begin(),
        ProfessionRescale::RemainingTbc::Budgets.end(),
        [&](auto const& row) { return row.propertyPool == remainingMapping.entry; });
    Player remainingOwner;
    remainingOwner.inWorld = true;
    Item remaining{remainingBudget.entry, static_cast<std::int32_t>(remainingMapping.original),
        0, 0, &remainingOwner, {}};
    ProfessionRescale::NormalizeProperty(&remaining);
    ProfessionRescale::NormalizeProperty(&remaining);
    assert(remaining.property == static_cast<std::int32_t>(remainingMapping.scaled));
    assert(remaining.writes == 1 && remaining.saves == 1);
    assert(ProfessionRescale::ItemPower(remainingBudget.entry, false) == remainingBudget.pve);
    Item outside{40111, 123, 0, 0, nullptr, {}};
    ProfessionRescale::NormalizeProperty(&outside);
    assert(outside.property == 123 && outside.writes == 0);
    auto const first = ProfessionRescale::Budgets.front();
    objects.items[first.entry].RequiredLevel = 70;
    ProfessionRescale::Load();
    assert(!ProfessionRescale::OwnsItem(first.entry));
    objects.items[first.entry].RequiredLevel = 60;
    objects.items[first.entry].RandomProperty = 13200;
    ProfessionRescale::Load();
    assert(!ProfessionRescale::OwnsItem(first.entry));
}
