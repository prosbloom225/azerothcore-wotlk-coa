#include <array>
#include <cassert>
#include <cstdint>
#include <map>
#include <optional>
#include <string>
#include <tuple>
#include <vector>

using uint8 = std::uint8_t;
using uint32 = std::uint32_t;
using int32 = std::int32_t;

enum ItemClass : uint32 { ITEM_CLASS_CONSUMABLE = 0, ITEM_CLASS_WEAPON = 2, ITEM_CLASS_ARMOR = 4 };
enum InventoryType : uint32
{
    INVTYPE_NON_EQUIP = 0,
    INVTYPE_HEAD = 1,
    INVTYPE_BODY = 4,
    INVTYPE_WRISTS = 9,
    INVTYPE_WEAPON = 13,
    INVTYPE_BAG = 18,
    INVTYPE_TABARD = 19
};
enum ItemQualities : uint32 { ITEM_QUALITY_UNCOMMON = 2, ITEM_QUALITY_RARE = 3, ITEM_QUALITY_EPIC = 4 };
enum InventoryResult : uint32 { EQUIP_ERR_OK = 0, EQUIP_ERR_CANT_EQUIP_LEVEL_I = 1,
    EQUIP_ERR_CAN_ONLY_DO_WITH_EMPTY_BAGS = 2 };
enum SpellCastResult : uint32
{
    SPELL_FAILED_AFFECTING_COMBAT = 0,
    SPELL_FAILED_BAD_TARGETS = 10,
    SPELL_FAILED_DONT_REPORT = 31,
    SPELL_CAST_OK = 255
};

struct ItemTemplate
{
    uint32 ItemId = 0;
    uint32 Class = ITEM_CLASS_ARMOR;
    uint32 InventoryType = INVTYPE_WRISTS;
    uint32 ItemLevel = 60;
    uint32 Quality = ITEM_QUALITY_UNCOMMON;
    bool combatSwap = false;
    bool CanChangeEquipStateInCombat() const { return combatSwap; }
};

struct ObjectMgr
{
    std::map<uint32, ItemTemplate> templates;
    ItemTemplate const* GetItemTemplate(uint32 entry) const
    {
        auto const found = templates.find(entry);
        return found == templates.end() ? nullptr : &found->second;
    }
};
ObjectMgr objectMgr;
ObjectMgr* sObjectMgr = &objectMgr;

struct WorldSession
{
    std::vector<uint32> queries;
    void SendItemQuerySingleResponse(uint32 entry) { queries.push_back(entry); }
};

struct Player;

struct Item
{
    uint32 entry = 0;
    Player* owner = nullptr;
    bool equipped = false;
    bool inTrade = false;
    bool filledBag = false;
    uint32 GetEntry() const { return entry; }
    ItemTemplate const* GetTemplate() const { return sObjectMgr->GetItemTemplate(entry); }
    Player* GetOwner() const { return owner; }
    bool IsEquipped() const { return equipped; }
    bool IsInTrade() const { return inTrade; }
    bool IsNotEmptyBag() const { return filledBag; }
};

struct Player
{
    WorldSession session;
    bool inCombat = false;
    InventoryResult canUse = EQUIP_ERR_OK;
    std::vector<uint32> destroyed;
    std::vector<InventoryResult> equipErrors;
    WorldSession* GetSession() { return &session; }
    bool IsInCombat() const { return inCombat; }
    InventoryResult CanUseItem(ItemTemplate const*) const { return canUse; }
    void DestroyItemCount(Item* item, uint32& count, bool) { destroyed.push_back(item->entry); count = 0; }
    void SendEquipError(InventoryResult error, Item*, Item*) { equipErrors.push_back(error); }
};

std::vector<std::string> messages;

struct ChatHandler
{
    explicit ChatHandler(WorldSession*) { }
    void SendSysMessage(char const* text) { messages.emplace_back(text); }
};

namespace ProfessionRescale
{
bool OwnsItem(uint32 entry) { return entry == 21849 || entry == 23758; }
}

namespace ZoneScaling
{
bool IsReputationItem(uint32 entry) { return entry == 29123 || entry == 44180; }
}

namespace ItemScaling
{
struct RuneRecord
{
    std::uint32_t baseEntry;
    std::uint32_t itemLevel;
    std::uint32_t quality;
};

std::map<uint32, RuneRecord> records;
std::vector<std::tuple<uint32, uint32, uint32>> acquired;
uint32 nextEntry = 4400001;

std::uint32_t AcquireRuneEntry(std::uint32_t baseEntry, std::uint32_t itemLevel, std::uint32_t quality)
{
    acquired.emplace_back(baseEntry, itemLevel, quality);
    if (!nextEntry)
        return 0;
    uint32 const entry = nextEntry++;
    records[entry] = { baseEntry, itemLevel, quality };
    ItemTemplate derived = *sObjectMgr->GetItemTemplate(baseEntry);
    derived.ItemId = entry;
    derived.ItemLevel = itemLevel;
    derived.Quality = quality;
    objectMgr.templates[entry] = derived;
    return entry;
}

std::optional<RuneRecord> RuneRecordOf(std::uint32_t entry)
{
    auto const found = records.find(entry);
    if (found == records.end())
        return std::nullopt;
    return found->second;
}
}

namespace UpgradeKits
{
std::uint32_t CraftedBaseOf(std::uint32_t entry) { return entry == 25000 || entry == 25001 ? 21849 : 0; }
}

namespace ItemReplacement
{
enum class RandomStats { Keep, Rescale };

struct Replacement
{
    Item* item;
    uint32 entry;
    RandomStats stats;
};
std::vector<Replacement> replacements;
bool succeeds = true;

bool Replace(Player*, Item* item, uint32 entry, RandomStats stats)
{
    replacements.push_back({ item, entry, stats });
    if (succeeds)
        item->entry = entry;
    return succeeds;
}
}

namespace ProfessionToken
{
struct Rune
{
    std::uint32_t Entry;
    std::uint32_t TargetLevel;
};
}

// ACTUAL_PROFESSION_TOKEN

namespace
{
constexpr uint32 Normal = 7800165;
constexpr uint32 Heroic = 7800168;
constexpr uint32 Mythic = 7800172;
constexpr uint32 Ascended = 7800175;
constexpr uint32 Bracers = 21849;
constexpr uint32 Goggles = 23758;
constexpr uint32 Unbudgeted = 30000;
constexpr uint32 Tabard = 30001;
constexpr uint32 KitTierHigh = 25000;
constexpr uint32 KitTierLow = 25001;
constexpr uint32 RepRare = 29123;
constexpr uint32 RepEpic = 44180;
constexpr uint32 VanillaRep = 21196;

void Reset()
{
    objectMgr.templates.clear();
    objectMgr.templates[Bracers] = { Bracers, ITEM_CLASS_ARMOR, INVTYPE_WRISTS, 60 };
    objectMgr.templates[Goggles] = { Goggles, ITEM_CLASS_ARMOR, INVTYPE_HEAD, 63, ITEM_QUALITY_EPIC };
    objectMgr.templates[Unbudgeted] = { Unbudgeted, ITEM_CLASS_ARMOR, INVTYPE_WRISTS, 60 };
    objectMgr.templates[Tabard] = { Tabard, ITEM_CLASS_ARMOR, INVTYPE_TABARD, 60 };
    objectMgr.templates[KitTierHigh] = { KitTierHigh, ITEM_CLASS_ARMOR, INVTYPE_WRISTS, 96 };
    objectMgr.templates[KitTierLow] = { KitTierLow, ITEM_CLASS_ARMOR, INVTYPE_WRISTS, 70, ITEM_QUALITY_RARE };
    objectMgr.templates[RepRare] = { RepRare, ITEM_CLASS_ARMOR, INVTYPE_WRISTS, 63, ITEM_QUALITY_RARE };
    objectMgr.templates[RepEpic] = { RepEpic, ITEM_CLASS_ARMOR, INVTYPE_HEAD, 64, ITEM_QUALITY_EPIC };
    objectMgr.templates[VanillaRep] = { VanillaRep, ITEM_CLASS_ARMOR, INVTYPE_HEAD, 60, ITEM_QUALITY_EPIC };
    for (uint32 rune : { Normal, Heroic, Mythic, Ascended })
        objectMgr.templates[rune] = { rune, ITEM_CLASS_CONSUMABLE, INVTYPE_NON_EQUIP, 60 };
    ItemScaling::records.clear();
    ItemScaling::acquired.clear();
    ItemScaling::nextEntry = 4400001;
    ItemReplacement::replacements.clear();
    ItemReplacement::succeeds = true;
    messages.clear();
}

struct Case
{
    Player player;
    Item rune;
    Item target;

    Case(uint32 runeEntry, uint32 targetEntry)
    {
        rune.entry = runeEntry;
        rune.owner = &player;
        target.entry = targetEntry;
        target.owner = &player;
    }

    SpellCastResult Use() { return ProfessionToken::Apply(&player, &rune, &target); }

    void AssertRefused(SpellCastResult expected)
    {
        uint32 const entry = target.entry;
        assert(Use() == expected);
        assert(player.destroyed.empty());
        assert(ItemReplacement::replacements.empty());
        assert(player.session.queries.empty());
        assert(target.entry == entry);
    }
};

void UpgradesCraftedBaseAtItsQualityToRuneLevel()
{
    Reset();
    Case use(Heroic, Bracers);
    assert(use.Use() == SPELL_CAST_OK);
    assert(ItemScaling::acquired.size() == 1);
    assert(ItemScaling::acquired[0] == std::make_tuple(Bracers, 70u, uint32(ITEM_QUALITY_UNCOMMON)));
    assert(objectMgr.templates[use.target.entry].Quality == ITEM_QUALITY_UNCOMMON);
    assert(ItemReplacement::replacements.size() == 1);
    assert(ItemReplacement::replacements[0].entry == 4400001);
    assert(ItemReplacement::replacements[0].stats == ItemReplacement::RandomStats::Rescale);
    assert(use.player.destroyed == std::vector<uint32>{ Heroic });
    assert(use.player.session.queries == std::vector<uint32>{ 4400001 });
    assert(messages.back() == "The rune reshapes the item.");
}

void ChainsRuneItemsFromTheCraftedBaseKeepingQuality()
{
    Reset();
    Case first(Heroic, Bracers);
    assert(first.Use() == SPELL_CAST_OK);

    Case higher(Mythic, first.target.entry);
    assert(higher.Use() == SPELL_CAST_OK);
    assert(ItemScaling::acquired.back() == std::make_tuple(Bracers, 74u, uint32(ITEM_QUALITY_UNCOMMON)));

    ItemReplacement::replacements.clear();
    Case lower(Heroic, higher.target.entry);
    lower.AssertRefused(SPELL_FAILED_DONT_REPORT);
    assert(messages.back() == "The rune is spent only when it raises an item's level.");

    ItemReplacement::replacements.clear();
    Case same(Mythic, higher.target.entry);
    same.AssertRefused(SPELL_FAILED_DONT_REPORT);
}

void KitTiersUseTheirCraftedBase()
{
    Reset();
    Case above(Ascended, KitTierHigh);
    above.AssertRefused(SPELL_FAILED_DONT_REPORT);
    assert(ItemScaling::acquired.empty());

    Case below(Ascended, KitTierLow);
    assert(below.Use() == SPELL_CAST_OK);
    assert(ItemScaling::acquired.back() == std::make_tuple(Bracers, 79u, uint32(ITEM_QUALITY_RARE)));
}

void EpicCraftsStayEpic()
{
    Reset();
    Case use(Ascended, Goggles);
    assert(use.Use() == SPELL_CAST_OK);
    assert(ItemScaling::acquired.back() == std::make_tuple(Goggles, 79u, uint32(ITEM_QUALITY_EPIC)));
}

void RefusesIneligibleTargets()
{
    Reset();
    Case(Heroic, Unbudgeted).AssertRefused(SPELL_FAILED_BAD_TARGETS);
    Case(Heroic, Tabard).AssertRefused(SPELL_FAILED_BAD_TARGETS);
    Case(Heroic, Heroic).AssertRefused(SPELL_FAILED_BAD_TARGETS);

    Case stranger(Heroic, Bracers);
    Player other;
    stranger.target.owner = &other;
    stranger.AssertRefused(SPELL_FAILED_BAD_TARGETS);

    Case trading(Heroic, Bracers);
    trading.target.inTrade = true;
    trading.AssertRefused(SPELL_FAILED_BAD_TARGETS);

    Case bag(Heroic, Bracers);
    bag.target.filledBag = true;
    bag.AssertRefused(SPELL_FAILED_DONT_REPORT);
    assert(bag.player.equipErrors == std::vector<InventoryResult>{ EQUIP_ERR_CAN_ONLY_DO_WITH_EMPTY_BAGS });

    Case notRune(Bracers, Goggles);
    notRune.AssertRefused(SPELL_FAILED_BAD_TARGETS);
    assert(ItemScaling::acquired.empty());
}

void EquippedTargetsFollowKitRules()
{
    Reset();
    Case unusable(Heroic, Bracers);
    unusable.target.equipped = true;
    unusable.player.canUse = EQUIP_ERR_CANT_EQUIP_LEVEL_I;
    unusable.AssertRefused(SPELL_FAILED_BAD_TARGETS);

    Case fighting(Heroic, Bracers);
    fighting.target.equipped = true;
    fighting.player.inCombat = true;
    fighting.AssertRefused(SPELL_FAILED_AFFECTING_COMBAT);

    objectMgr.templates[Bracers].combatSwap = true;
    Case swappable(Mythic, Bracers);
    swappable.target.equipped = true;
    swappable.player.inCombat = true;
    assert(swappable.Use() == SPELL_CAST_OK);

    Case bagged(Ascended, Bracers);
    bagged.player.inCombat = true;
    bagged.player.canUse = EQUIP_ERR_CANT_EQUIP_LEVEL_I;
    assert(bagged.Use() == SPELL_CAST_OK);
}

void KeepsRuneWhenNoEntryCanBeMade()
{
    Reset();
    ItemScaling::nextEntry = 0;
    Case use(Heroic, Bracers);
    use.AssertRefused(SPELL_FAILED_DONT_REPORT);
    assert(messages.back() == "The rune cannot reshape this item.");
}

void KeepsRuneWhenReplacementFails()
{
    Reset();
    ItemReplacement::succeeds = false;
    Case use(Heroic, Bracers);
    assert(use.Use() == SPELL_FAILED_DONT_REPORT);
    assert(ItemReplacement::replacements.size() == 1);
    assert(use.player.destroyed.empty());
    assert(use.player.session.queries.empty());
    assert(use.target.entry == Bracers);
}

void UpgradesReputationItemKeepingQuality()
{
    Reset();
    Case first(Normal, RepEpic);
    assert(first.Use() == SPELL_CAST_OK);
    assert(ItemScaling::acquired.back() == std::make_tuple(RepEpic, 65u, uint32(ITEM_QUALITY_EPIC)));

    Case higher(Mythic, first.target.entry);
    assert(higher.Use() == SPELL_CAST_OK);
    assert(ItemScaling::acquired.back() == std::make_tuple(RepEpic, 74u, uint32(ITEM_QUALITY_EPIC)));

    Case rare(Heroic, RepRare);
    assert(rare.Use() == SPELL_CAST_OK);
    assert(ItemScaling::acquired.back() == std::make_tuple(RepRare, 70u, uint32(ITEM_QUALITY_RARE)));
}

void RefusesVanillaReputationItem()
{
    Reset();
    Case(Heroic, VanillaRep).AssertRefused(SPELL_FAILED_BAD_TARGETS);
    assert(ItemScaling::acquired.empty());
}

void FindsEveryRaidRune()
{
    assert(ProfessionToken::FindRune(Normal)->TargetLevel == 65);
    assert(ProfessionToken::FindRune(Heroic)->TargetLevel == 70);
    assert(ProfessionToken::FindRune(Mythic)->TargetLevel == 74);
    assert(ProfessionToken::FindRune(Ascended)->TargetLevel == 79);
    assert(!ProfessionToken::FindRune(Bracers));

    struct RaidRunes
    {
        uint32 FirstEntry;
        std::array<uint32, 4> Levels;
    };
    for (RaidRunes const& raid : { RaidRunes{ 7800210, { 71, 76, 80, 85 } }, RaidRunes{ 7800220, { 78, 83, 87, 92 } },
        RaidRunes{ 7800230, { 88, 93, 97, 102 } }, RaidRunes{ 7800240, { 90, 95, 99, 104 } } })
        for (uint32 difficulty = 0; difficulty < raid.Levels.size(); ++difficulty)
        {
            ProfessionToken::Rune const* rune = ProfessionToken::FindRune(raid.FirstEntry + difficulty);
            assert(rune && rune->TargetLevel == raid.Levels[difficulty]);
        }
    assert(!ProfessionToken::FindRune(7800214) && !ProfessionToken::FindRune(7800200));
}
}

std::string Described(uint32 entry, std::string description)
{
    ProfessionToken::AppendRuneLine(entry, description);
    return description;
}

void DescribesRuneTargetsInItemQueries()
{
    Reset();
    std::string const eligible = "Can be reshaped by a profession rune.";
    assert(Described(Bracers, "") == eligible);
    assert(Described(Goggles, "It's safe!") == "It's safe!\n" + eligible);
    assert(Described(KitTierLow, "@Refined@") == "@Refined@" + eligible);
    assert(Described(KitTierHigh, "@Dungeon: The Mechanar@Forged in...") ==
        "@Dungeon: The Mechanar@Forged in...\n" + eligible);
    assert(Described(Bracers, "@Unclosed") == "@Unclosed\n" + eligible);

    Case use(Heroic, Bracers);
    assert(use.Use() == SPELL_CAST_OK);
    assert(Described(use.target.entry, "") == "Reshaped by a profession rune to item level 70.");
    Case kit(Ascended, KitTierLow);
    assert(kit.Use() == SPELL_CAST_OK);
    assert(Described(kit.target.entry, "@Refined@") == "@Refined@Reshaped by a profession rune to item level 79.");

    for (uint32 entry : { Unbudgeted, Tabard, 99999u })
        assert(Described(entry, "@Bat@Flavor") == "@Bat@Flavor");
}

void DescribesTheItemLevelOfEveryRune()
{
    Reset();
    assert(Described(Normal, "0") == "Item Level 65");
    assert(Described(Heroic, "") == "Item Level 70");
    assert(Described(Ascended, "@Bat@Flavor") == "@Bat@Item Level 79");
    assert(Described(7800212, "0") == "Item Level 80");
    assert(Described(7800243, "0") == "Item Level 104");
}

void LootsTheRuneOfTheInstanceDifficulty()
{
    using ProfessionToken::DifficultyRune;
    assert(DifficultyRune(531, 7800220, 0) == 7800220);
    assert(DifficultyRune(531, 7800220, 1) == 7800221);
    assert(DifficultyRune(531, 7800220, 3) == 7800223);
    assert(DifficultyRune(533, 7800230, 2) == 7800232);
    assert(DifficultyRune(532, 7800240, 3) == 7800243);
    assert(DifficultyRune(532, 7800240, 4) == 7800240);
    assert(DifficultyRune(532, 7800230, 2) == 7800230);
    assert(DifficultyRune(469, 7800210, 2) == 7800210);
    assert(DifficultyRune(533, 22353, 1) == 22353);
}

int main()
{
    UpgradesCraftedBaseAtItsQualityToRuneLevel();
    ChainsRuneItemsFromTheCraftedBaseKeepingQuality();
    KitTiersUseTheirCraftedBase();
    EpicCraftsStayEpic();
    RefusesIneligibleTargets();
    EquippedTargetsFollowKitRules();
    KeepsRuneWhenNoEntryCanBeMade();
    KeepsRuneWhenReplacementFails();
    UpgradesReputationItemKeepingQuality();
    RefusesVanillaReputationItem();
    FindsEveryRaidRune();
    LootsTheRuneOfTheInstanceDifficulty();
    DescribesRuneTargetsInItemQueries();
    DescribesTheItemLevelOfEveryRune();
    return 0;
}
