#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <map>
#include <cmath>
#include <memory>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <vector>

using uint32 = std::uint32_t;
using int32 = std::int32_t;
using uint8 = std::uint8_t;

constexpr uint32 ITEM_QUALITY_UNCOMMON = 2;
constexpr uint32 ITEM_QUALITY_RARE = 3;
constexpr uint32 ITEM_QUALITY_EPIC = 4;
struct RandomPropertiesPointsEntry
{
    uint32 EpicPropertiesPoints[5]{};
    uint32 RarePropertiesPoints[5]{};
    uint32 UncommonPropertiesPoints[5]{};
};
struct RandomPropertiesPointStore
{
    std::unordered_map<uint32, RandomPropertiesPointsEntry> Rows;
    RandomPropertiesPointsEntry const* LookupEntry(uint32 level) const
    {
        auto const found = Rows.find(level);
        return found == Rows.end() ? nullptr : &found->second;
    }
};
RandomPropertiesPointStore sRandomPropertiesPointsStore;
enum ItemClass : uint32 { ITEM_CLASS_WEAPON = 2, ITEM_CLASS_ARMOR = 4 };
enum InventoryType : uint32
{
    INVTYPE_NON_EQUIP = 0,
    INVTYPE_BODY = 4,
    INVTYPE_SHOULDERS = 3,
    INVTYPE_HANDS = 10,
    INVTYPE_WAIST = 6,
    INVTYPE_FEET = 8,
    INVTYPE_NECK = 2,
    INVTYPE_WRISTS = 9,
    INVTYPE_FINGER = 11,
    INVTYPE_SHIELD = 14,
    INVTYPE_CLOAK = 16,
    INVTYPE_HOLDABLE = 23,
    INVTYPE_WEAPONMAINHAND = 21,
    INVTYPE_WEAPONOFFHAND = 22,
    INVTYPE_RANGED = 15,
    INVTYPE_THROWN = 25,
    INVTYPE_RANGEDRIGHT = 26,
    INVTYPE_TRINKET = 12,
    INVTYPE_WEAPON = 13,
    INVTYPE_BAG = 18,
    INVTYPE_TABARD = 19,
    INVTYPE_ROBE = 20
};
constexpr int ITEM_CHANGED = 1;
constexpr uint32 ITEM_FIELD_RANDOM_PROPERTIES_ID = 12;
constexpr uint32 ITEM_FIELD_PROPERTY_SEED = 13;
constexpr uint32 EQUIP_ERR_INVENTORY_FULL = 1;

struct ObjectGuid
{
    uint32 value = 0;
    uint32 GetCounter() const { return value; }
    std::uint64_t GetRawValue() const { return value; }
    bool operator==(ObjectGuid const& other) const { return value == other.value; }
};

struct Creature;
struct GroupReference;
struct Group;
struct Item;
struct Player;
struct WorldSession;

struct _ItemStat
{
    uint32 ItemStatType = 0;
    int32 ItemStatValue = 0;
};

struct ItemTemplate
{
    uint32 ItemId = 0;
    uint32 Class = 0;
    uint32 InventoryType = 0;
    uint32 ItemLevel = 0;
    uint32 Quality = 0;
    std::array<_ItemStat, 10> ItemStat{};
    uint32 StatsCount = 0;
    int32 RandomProperty = 0;
    int32 RandomSuffix = 0;
};

struct ObjectMgr
{
    std::unordered_map<uint32, ItemTemplate> items;
    ItemTemplate const* GetItemTemplate(uint32 id) const
    {
        auto entry = items.find(id);
        return entry == items.end() ? nullptr : &entry->second;
    }
};
ObjectMgr objects;
ObjectMgr* sObjectMgr = &objects;

struct Creature
{
    uint32 entry = 0;
    uint32 GetEntry() const { return entry; }
};

struct WorldSession
{
    std::vector<uint32> queries;
    bool bot = false;
    bool IsBot() const { return bot; }
    void SendItemQuerySingleResponse(uint32 entry) { queries.push_back(entry); }
};

struct Item
{
    uint32 guid = 0;
    ItemTemplate proto{};
    ItemTemplate* scaledProto = nullptr;
    Player* owner = nullptr;
    bool equipped = false;
    uint8 slot = 0;
    int32 randomProperty = 0;
    uint32 suffixFactor = 0;
    std::array<uint32, 12> enchantments{};
    uint32 GetEntry() const { return proto.ItemId; }
    ItemTemplate const* GetTemplate() const { return scaledProto ? scaledProto : &proto; }
    Player* GetOwner() const { return owner; }
    ObjectGuid GetGUID() const { return ObjectGuid{ guid }; }
    int32 GetItemRandomPropertyId() const { return randomProperty; }
    void SetInt32Value(uint32 field, int32 value)
    {
        assert(field == ITEM_FIELD_RANDOM_PROPERTIES_ID);
        randomProperty = value;
    }
    void UpdateItemSuffixFactor() { suffixFactor = 700 + GetTemplate()->ItemLevel + GetTemplate()->Quality; }
    void SetItemRandomProperties(int32 value) { randomProperty = value; }
    uint32 GetEnchantmentId(uint8 index) const { return enchantments[index]; }
    void SetEnchantment(uint8 index, uint32 enchantment, uint32, uint32) { enchantments[index] = enchantment; }
    void SendUpdateToPlayer(Player*) { }
    uint32 GetUInt32Value(uint32 field) const { return field == ITEM_FIELD_PROPERTY_SEED ? suffixFactor : 0; }
    void SetUInt32Value(uint32 field, uint32 value) { assert(field == ITEM_FIELD_PROPERTY_SEED); suffixFactor = value; }
    void SetState(int, Player*) { }
    bool IsEquipped() const { return equipped; }
    uint8 GetSlot() const { return slot; }
};

namespace ProfessionToken
{
std::uint32_t CurrentLevel(Item const* item);
}

struct ModChange
{
    char kind = 0;
    bool apply = false;
    uint32 level = 0;
    uint32 suffixFactor = 0;
};

struct GroupReference
{
    GroupReference* next() { return nullptr; }
    Player* GetSource() const { return nullptr; }
};

struct Group
{
    GroupReference* GetFirstMember() { return nullptr; }
};

struct Player
{
    std::vector<std::pair<Item*, uint32>> destroyed;
    std::vector<uint32> added;
    WorldSession* session = nullptr;
    uint32 applied = 0;
    Item* GetItemByGuid(uint32) const { return nullptr; }
    template <typename T>
    void DestroyItemCount(T* item, uint32 count, bool)
    {
        destroyed.push_back({ reinterpret_cast<Item*>(item), count });
    }
    ObjectGuid GetGUID() const { return ObjectGuid{ 1 }; }
    bool AddItem(uint32 entry, uint32)
    {
        added.push_back(entry);
        return true;
    }
    void SendEquipError(uint32, Item*, Item*) { }
    WorldSession* GetSession() const { return session; }
    bool IsInMap(Creature const*) const { return true; }
    bool IsAtLootRewardDistance(Creature const*) const { return true; }
    Group* GetGroup() const { return nullptr; }
    std::vector<ModChange> changes;
    void _ApplyItemMods(Item* item, uint8, bool apply)
    {
        assert(item);
        ++applied;
        changes.push_back({ 'm', apply, ProfessionToken::CurrentLevel(item), item->suffixFactor });
    }
    void ApplyEnchantment(Item* item, bool apply)
    {
        assert(item);
        changes.push_back({ 'e', apply, ProfessionToken::CurrentLevel(item), item->suffixFactor });
    }
};

struct RandomPropertyEntry { uint32 ID; std::array<uint32, 5> Enchantment{}; };
struct RandomSuffixEntry { uint32 ID; std::array<uint32, 5> Enchantment{}; };
struct StoreStub
{
    std::unordered_map<uint32, RandomPropertyEntry> rows;
    RandomPropertyEntry const* LookupEntry(uint32 id) const
    {
        auto found = rows.find(id);
        return found == rows.end() ? nullptr : &found->second;
    }
};
struct SuffixStoreStub
{
    std::unordered_map<uint32, RandomSuffixEntry> rows;
    RandomSuffixEntry const* LookupEntry(uint32 id) const
    {
        auto found = rows.find(id);
        return found == rows.end() ? nullptr : &found->second;
    }
};
StoreStub sItemRandomPropertiesStore;
SuffixStoreStub sItemRandomSuffixStore;
bool HasItemEnchantTemplate(int32) { return true; }
std::vector<uint32> GetItemEnchantModChoices(int32 pool) { return { uint32(pool) }; }

namespace ProfessionRescale
{
bool owned = true;
bool OwnsItem(uint32) { return owned; }
}

namespace ItemScaling
{
std::unique_ptr<ItemTemplate> DeriveTemplate(uint32 entry, ItemTemplate const& base, uint32 level, uint32 quality)
{
    auto result = std::make_unique<ItemTemplate>(base);
    result->ItemId = entry;
    result->ItemLevel = level;
    result->Quality = quality ? quality : base.Quality;
    double const budget = (double(level) / double(base.ItemLevel)) *
        (double(result->Quality) / double(base.Quality));
    for (auto& stat : result->ItemStat)
        stat.ItemStatValue = int32(std::lround(stat.ItemStatValue * budget));
    return result;
}
}

struct Field
{
    uint32 value = 0;
    template <typename T>
    T Get() const { return T(value); }
    template <typename T>
    T Get(uint32) const { return T(value); }
};
struct ResultSet
{
    std::vector<std::vector<Field>> rows;
    std::size_t row = 0;
    bool NextRow() { return ++row < rows.size(); }
    Field* Fetch() { return rows[row].data(); }
};
using QueryResult = std::shared_ptr<ResultSet>;
struct DatabaseStub
{
    std::vector<std::string> executed;
    std::vector<std::string> queried;
    std::map<std::string, std::vector<std::vector<Field>>> results;
    QueryResult Query(std::string const& sql)
    {
        queried.push_back(sql);
        for (auto const& [table, rows] : results)
            if (sql.find(table) != std::string::npos && !rows.empty())
                return std::make_shared<ResultSet>(ResultSet{ rows });
        return nullptr;
    }
    template <typename... Args>
    void Execute(std::string const& sql, Args&&...)
    {
        executed.push_back(sql);
    }
};
DatabaseStub CharacterDatabase;
DatabaseStub WorldDatabase;

struct ChatHandler
{
    explicit ChatHandler(WorldSession*) { }
    void SendSysMessage(std::string const&) { }
};

namespace ProfessionToken
{
struct Rune
{
    std::uint32_t Entry;
    std::uint32_t TargetLevel;
};
}

namespace NativeItemScaling
{
std::vector<Item const*> announced;
void AnnounceLevel(Player*, Item const* item) { announced.push_back(item); }
}

// ACTUAL_PROFESSION_TOKEN

namespace
{
ItemTemplate Craft(uint32 entry, uint32 level, uint32 inventory = INVTYPE_ROBE, uint32 itemClass = ITEM_CLASS_ARMOR)
{
    ItemTemplate proto;
    proto.ItemId = entry;
    proto.Class = itemClass;
    proto.InventoryType = inventory;
    proto.ItemLevel = level;
    proto.Quality = 2;
    proto.StatsCount = 4;
    proto.ItemStat[0] = { 4, 10 };
    proto.ItemStat[1] = { 7, 10 };
    proto.ItemStat[2] = { 6, 8 };
    proto.ItemStat[3] = { 45, 6 };
    proto.RandomProperty = 6250036;
    objects.items[entry] = proto;
    return proto;
}

uint32 MakeRune(uint32 entry)
{
    objects.items[entry] = ItemTemplate{ entry, 12, 0, 0, 1, 0, 0 };
    return entry;
}

Item RuneItem(uint32 guid, uint32 entry)
{
    Item rune;
    rune.guid = guid;
    rune.proto = objects.items.at(entry);
    return rune;
}
}

int main()
{
    ProfessionToken::LoadLevels();
    auto mentions = [](DatabaseStub const& database, char const* table)
    {
        return std::any_of(database.queried.begin(), database.queried.end(),
            [table](std::string const& sql) { return sql.find(table) != std::string::npos; });
    };
    assert(mentions(WorldDatabase, "`coa_profession_item_budget`"));
    assert(!mentions(CharacterDatabase, "`coa_profession_item_budget`"));
    assert(!mentions(WorldDatabase, "`character_item_scaling`"));

    assert(ProfessionToken::FindRune(7800165)->TargetLevel == 65);
    assert(ProfessionToken::FindRune(7800168)->TargetLevel == 68);
    assert(ProfessionToken::FindRune(7800172)->TargetLevel == 72);
    assert(ProfessionToken::FindRune(7800175)->TargetLevel == 75);
    assert(!ProfessionToken::FindRune(7800161) && !ProfessionToken::FindRune(42));

    WorldSession session;
    Player player;
    player.session = &session;

    ItemTemplate chest = Craft(28483, 65);
    Item target;
    target.guid = 42;
    target.proto = chest;
    target.owner = &player;
    target.randomProperty = 6250036;

    assert(ProfessionToken::IsEligibleCraft(&target));
    ProfessionRescale::owned = false;
    assert(!ProfessionToken::IsEligibleCraft(&target));
    ProfessionRescale::owned = true;

    ItemTemplate bag = Craft(28484, 65, INVTYPE_BAG);
    Item bagItem;
    bagItem.proto = bag;
    assert(!ProfessionToken::IsEligibleCraft(&bagItem));
    ItemTemplate tabard = Craft(28485, 65, INVTYPE_TABARD);
    Item tabardItem;
    tabardItem.proto = tabard;
    assert(!ProfessionToken::IsEligibleCraft(&tabardItem));
    ItemTemplate axe = Craft(23497, 60, INVTYPE_WEAPON, ITEM_CLASS_WEAPON);
    Item axeItem;
    axeItem.proto = axe;
    assert(ProfessionToken::IsEligibleCraft(&axeItem));
    assert(!ProfessionToken::IsEligibleCraft(nullptr));

    assert(ProfessionToken::CurrentLevel(&target) == 65);
    assert(ProfessionToken::CurrentLevel(nullptr) == 0);
    for (uint32 level : { 60u, 65u, 68u, 72u, 75u })
    {
        RandomPropertiesPointsEntry points;
        points.UncommonPropertiesPoints[1] = level * 10;
        points.EpicPropertiesPoints[1] = level * 20;
        sRandomPropertiesPointsStore.Rows[level] = points;
    }

    Item normal = RuneItem(10, MakeRune(7800165));
    Item heroic = RuneItem(11, MakeRune(7800168));
    Item mythic = RuneItem(12, MakeRune(7800172));
    Item ascended = RuneItem(13, MakeRune(7800175));

    assert(!ProfessionToken::Apply(&player, &normal, &target));
    assert(player.destroyed.empty());
    assert(!ProfessionToken::Apply(&player, nullptr, &target));
    assert(!ProfessionToken::Apply(&player, &heroic, nullptr));
    assert(!ProfessionToken::Apply(&player, &heroic, &heroic));

    Item other;
    other.guid = 43;
    other.proto = chest;
    other.owner = &player;
    other.randomProperty = 6250036;

    assert(ProfessionToken::Apply(&player, &heroic, &target));
    assert(!NativeItemScaling::announced.empty() && NativeItemScaling::announced.back() == &target);
    assert(ProfessionToken::CurrentLevel(&target) == 68);
    assert(ProfessionToken::CurrentLevel(&other) == 65);
    assert(!ProfessionToken::Derived(&other));
    assert(player.destroyed.size() == 1 && player.destroyed[0].second == 1);
    assert(session.queries == std::vector<uint32>{ 28483 });

    ItemTemplate const* derived = ProfessionToken::Derived(&target);
    assert(derived && derived->ItemLevel == 68 && derived->ItemId == 28483);
    assert(derived->Quality == 4);
    assert(derived->ItemStat[0].ItemStatValue > chest.ItemStat[0].ItemStatValue);
    assert(derived->ItemStat[1].ItemStatValue > chest.ItemStat[1].ItemStatValue);
    assert(derived->ItemStat[2].ItemStatValue > chest.ItemStat[2].ItemStatValue);
    assert(derived->ItemStat[3].ItemStatValue > chest.ItemStat[3].ItemStatValue);
    assert(derived->ItemStat[2].ItemStatType == chest.ItemStat[2].ItemStatType);
    assert(derived->ItemStat[3].ItemStatType == chest.ItemStat[3].ItemStatType);
    assert(derived->RandomProperty == 6250036 && derived->RandomSuffix == 0);
    assert(target.suffixFactor == 0);
    assert(target.randomProperty == 6250036);

    size_t destroyed = player.destroyed.size();
    assert(!ProfessionToken::Apply(&player, &normal, &target));
    assert(!ProfessionToken::Apply(&player, &heroic, &target));
    assert(ProfessionToken::CurrentLevel(&target) == 68);
    assert(player.destroyed.size() == destroyed);

    assert(ProfessionToken::Apply(&player, &mythic, &target));
    assert(ProfessionToken::CurrentLevel(&target) == 72);
    assert(ProfessionToken::Derived(&target)->ItemLevel == 72);
    assert(!ProfessionToken::Apply(&player, &heroic, &target));
    assert(ProfessionToken::Apply(&player, &ascended, &target));
    assert(ProfessionToken::CurrentLevel(&target) == 75);
    assert(!ProfessionToken::Apply(&player, &mythic, &target));
    assert(ProfessionToken::Derived(&target)->ItemLevel == 75);

    assert(ProfessionToken::Apply(&player, &heroic, &other));
    assert(ProfessionToken::CurrentLevel(&other) == 68);
    assert(ProfessionToken::CurrentLevel(&target) == 75);

    assert(std::any_of(CharacterDatabase.executed.begin(), CharacterDatabase.executed.end(),
        [](std::string const& sql) { return sql.find("`character_item_scaling`") != std::string::npos; }));
    assert(std::none_of(CharacterDatabase.executed.begin(), CharacterDatabase.executed.end(),
        [](std::string const& sql) { return sql.find("item_template") != std::string::npos; }));

    ItemTemplate suffixCraft = Craft(23482, 60, INVTYPE_HANDS, ITEM_CLASS_ARMOR);
    suffixCraft.RandomSuffix = -128;
    objects.items[suffixCraft.ItemId] = suffixCraft;
    Item suffixed;
    suffixed.guid = 77;
    suffixed.proto = suffixCraft;
    suffixed.owner = &player;
    suffixed.randomProperty = -128;
    Item suffixRune = RuneItem(14, MakeRune(7800168));
    assert(ProfessionToken::Apply(&player, &suffixRune, &suffixed));
    suffixed.scaledProto = const_cast<ItemTemplate*>(ProfessionToken::Derived(&suffixed));
    assert(suffixed.randomProperty == -128);
    assert(suffixed.scaledProto->RandomSuffix == -128);
    assert(suffixed.suffixFactor == 1360);

    target.equipped = true;
    target.slot = 4;
    Item ascended2 = RuneItem(15, MakeRune(7800175));
    assert(!ProfessionToken::Apply(&player, &ascended2, &target));
    target.slot = 5;

    Item worn;
    worn.guid = 90;
    worn.proto = suffixCraft;
    worn.owner = &player;
    worn.randomProperty = -128;
    worn.suffixFactor = 600;
    worn.equipped = true;
    worn.slot = 9;
    player.changes.clear();
    Item wornRune = RuneItem(16, MakeRune(7800168));
    assert(ProfessionToken::Apply(&player, &wornRune, &worn));
    assert(player.changes.size() == 4);
    for (std::size_t index : { 0u, 1u })
    {
        assert(!player.changes[index].apply);
        assert(player.changes[index].level == 60 && player.changes[index].suffixFactor == 600);
    }
    for (std::size_t index : { 2u, 3u })
    {
        assert(player.changes[index].apply);
        assert(player.changes[index].level == 68 && player.changes[index].suffixFactor == 1360);
    }
    assert(player.changes[0].kind == 'e' && player.changes[1].kind == 'm');
    assert(player.changes[2].kind == 'm' && player.changes[3].kind == 'e');
    assert(worn.suffixFactor == 1360);

    player.changes.clear();
    Item unequipped;
    unequipped.guid = 91;
    unequipped.proto = suffixCraft;
    unequipped.owner = &player;
    unequipped.randomProperty = -128;
    Item packRune = RuneItem(17, MakeRune(7800168));
    assert(ProfessionToken::Apply(&player, &packRune, &unequipped));
    assert(player.changes.empty());

    assert(ProfessionToken::SuffixFactor(&worn) == 1360);
    assert(ProfessionToken::SuffixFactor(&target) == 0);
    Item plain;
    plain.guid = 92;
    plain.proto = suffixCraft;
    plain.randomProperty = -128;
    assert(ProfessionToken::SuffixFactor(&plain) == 0);
    assert(ProfessionToken::SuffixFactor(nullptr) == 0);

    Item collided;
    collided.guid = (1u << 24) + 28483u;
    collided.proto = axe;
    collided.owner = &player;
    Item collidedRune = RuneItem(18, MakeRune(7800168));
    assert(ProfessionToken::Apply(&player, &collidedRune, &collided));
    ItemTemplate const* queried = ProfessionToken::DerivedForQuery(28483, 68);
    ItemTemplate const* instance = ProfessionToken::Derived(&collided);
    assert(queried && instance && queried != instance);
    assert(queried->ItemId == 28483 && instance->ItemId == 23497);

    WorldDatabase.results["`coa_profession_item_budget`"] = { { Field{ 23482 } }, { Field{ 28483 } } };
    CharacterDatabase.results["`character_item_scaling`"] = {
        { Field{ 500 }, Field{ 28483 }, Field{ 72 } },
        { Field{ 501 }, Field{ 23482 }, Field{ 75 } },
        { Field{ 502 }, Field{ 99999 }, Field{ 75 } } };
    ProfessionToken::LoadLevels();

    Item reloaded;
    reloaded.guid = 500;
    reloaded.proto = chest;
    assert(ProfessionToken::CurrentLevel(&reloaded) == 72);
    ItemTemplate const* restored = ProfessionToken::Derived(&reloaded);
    assert(restored && restored->ItemLevel == 72 && restored->Quality == 4);
    assert(restored->ItemStat[0].ItemStatValue > chest.ItemStat[0].ItemStatValue);

    Item reloadedSuffix;
    reloadedSuffix.guid = 501;
    reloadedSuffix.proto = suffixCraft;
    reloadedSuffix.randomProperty = -128;
    assert(ProfessionToken::SuffixFactor(&reloadedSuffix) == 1500);

    Item foreign;
    foreign.guid = 502;
    foreign.proto = chest;
    assert(ProfessionToken::CurrentLevel(&foreign) == 65);
    assert(!ProfessionToken::Derived(&foreign));
}
