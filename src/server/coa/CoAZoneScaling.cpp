/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */
#include "CoAZoneScaling.h"
#include "AscensionItemScaling.h"
#include "CoADungeonRescale.h"
#include "CoAProfessionRescale.h"
#include "CoAZoneScalingPolicy.h"
#include "Creature.h"
#include "DBCStores.h"
#include "DatabaseEnv.h"
#include "Field.h"
#include "Log.h"
#include "Item.h"
#include "Map.h"
#include "ObjectMgr.h"
#include "QueryResult.h"
#include "TemporarySummon.h"
#include "World.h"
#include <array>
#include <map>
#include <utility>
#include <unordered_set>

namespace
{
char const* const RuntimeKey = "CoA.ZoneScaling";
char const* const FallbackKey = "CoA.ZoneScaling.Fallback";

struct Runtime : DataMap::Base
{
    std::uint32_t entry = 0;
    ZoneScaling::Definition zone;
    ZoneScaling::Budget budget;
};

struct Fallback : DataMap::Base
{
    std::uint32_t zone = 0;
    std::uint8_t originalLevel = 0;
};

std::map<std::uint32_t, ZoneScaling::Definition> Zones;
std::map<std::pair<std::uint32_t, std::uint32_t>, ZoneScaling::Budget> Budgets;
std::map<std::uint32_t, std::pair<std::uint32_t, std::uint32_t>> Items;
std::unordered_set<std::uint32_t> Maps;
std::unordered_set<std::uint32_t> ReputationItems;
std::map<std::pair<std::uint32_t, std::int32_t>, std::int32_t> Properties;

constexpr std::array<std::uint32_t, 18> ReputationEnchantments = {
    3806, 3807, 3808, 3809, 3810, 3811, 3812, 3813, 3814, 3815, 3816, 3817, 3818, 3819, 3820, 3842, 3875, 3876
};

void CapReputationEnchantments()
{
    for (std::uint32_t id : ReputationEnchantments)
        if (SpellItemEnchantmentEntry const* enchantment = sSpellItemEnchantmentStore.LookupEntry(id))
            if (enchantment->requiredLevel > 60)
                const_cast<SpellItemEnchantmentEntry*>(enchantment)->requiredLevel = 60;
}

bool OutdoorCombatant(Creature const* creature)
{
    if (TempSummon const* summon = creature->ToTempSummon())
        if (summon->GetSummonerGUID().IsPlayer() && creature->HasUnitTypeMask(UNIT_MASK_MINION))
            return false;
    return creature->FindMap() && !creature->FindMap()->IsDungeon() &&
        !creature->FindMap()->IsBattlegroundOrArena() && !creature->FindMap()->IsScriptedPrivateInstance() &&
        !creature->IsPet() && !creature->IsTotem() && !creature->IsTrigger() && !creature->IsCritter() &&
        !creature->IsControlledByPlayer() && !creature->GetCharmerOrOwnerPlayerOrPlayerItself();
}

bool Eligible(Creature const* creature)
{
    return creature && Maps.count(creature->GetMapId()) && OutdoorCombatant(creature);
}

bool LevelCapped(Creature const* creature)
{
    return creature && ZoneScaling::HasOutdoorLevelCap(creature->GetMapId()) && OutdoorCombatant(creature);
}

Runtime const* State(Unit const* attacker)
{
    Creature const* creature = attacker ? attacker->ToCreature() : nullptr;
    return Eligible(creature) ? creature->CustomData.Get<Runtime>(RuntimeKey) : nullptr;
}
}

void ZoneScaling::Load()
{
    CapReputationEnchantments();
    Zones.clear();
    Budgets.clear();
    Items.clear();
    ReputationItems.clear();
    Maps.clear();
    Properties.clear();
    if (!WorldDatabase.Query("SHOW TABLES LIKE 'coa_zone_scaling'"))
        return;
    if (QueryResult result = WorldDatabase.Query(
        "SELECT zone_id,map_id,zone_order,health_step,damage_step FROM coa_zone_scaling WHERE enabled=1"))
        do
        {
            Field* row = result->Fetch();
            Definition zone{ row[0].Get<std::uint32_t>(), row[1].Get<std::uint32_t>(),
                row[2].Get<std::uint32_t>(), row[3].Get<float>(), row[4].Get<float>() };
            if (Valid(zone))
            {
                Zones.emplace(zone.zone, zone);
                Maps.insert(zone.map);
            }
            else
                LOG_ERROR("server.loading", "Invalid outdoor scaling definition for zone {}", zone.zone);
        } while (result->NextRow());
    if (QueryResult result = WorldDatabase.Query(
        "SELECT zone_id,entry,level,health,melee_multiplier,spell_multiplier FROM coa_zone_creature_budget"))
        do
        {
            Field* row = result->Fetch();
            Budget budget{ row[2].Get<std::uint8_t>(), row[3].Get<std::uint32_t>(),
                row[4].Get<float>(), row[5].Get<float>() };
            if (Valid(budget) && Zones.count(row[0].Get<std::uint32_t>()))
                Budgets.emplace(std::make_pair(row[0].Get<std::uint32_t>(), row[1].Get<std::uint32_t>()), budget);
            else
                LOG_ERROR("server.loading", "Invalid outdoor creature budget for zone {}, entry {}",
                    row[0].Get<std::uint32_t>(), row[1].Get<std::uint32_t>());
        } while (result->NextRow());
    if (QueryResult result = WorldDatabase.Query("SELECT zone_id,entry,pve_power,pvp_power FROM coa_zone_item_budget"))
        do
        {
            Field* row = result->Fetch();
            if (Zones.count(row[0].Get<std::uint32_t>()))
                Items.emplace(row[1].Get<std::uint32_t>(),
                    std::make_pair(row[2].Get<std::uint32_t>(), row[3].Get<std::uint32_t>()));
        } while (result->NextRow());
    if (QueryResult result = WorldDatabase.Query(
        "SELECT zone_id,entry,original_property,scaled_property FROM coa_zone_property_mapping"))
        do
        {
            Field* row = result->Fetch();
            std::uint32_t const entry = row[1].Get<std::uint32_t>();
            if (Zones.count(row[0].Get<std::uint32_t>()))
                Properties.emplace(std::make_pair(entry, row[2].Get<std::int32_t>()), row[3].Get<std::int32_t>());
        } while (result->NextRow());
    if (WorldDatabase.Query("SHOW TABLES LIKE 'coa_reputation_item_budget'"))
        if (QueryResult result = WorldDatabase.Query("SELECT entry,pve_power,pvp_power FROM coa_reputation_item_budget"))
            do
            {
                Field* row = result->Fetch();
                ReputationItems.insert(row[0].Get<std::uint32_t>());
                Items.insert_or_assign(row[0].Get<std::uint32_t>(),
                    std::make_pair(row[1].Get<std::uint32_t>(), row[2].Get<std::uint32_t>()));
            } while (result->NextRow());
    LOG_INFO("server.loading", "Loaded {} outdoor zones, {} creatures, {} items and {} property mappings",
        Zones.size(), Budgets.size(), Items.size(), Properties.size());
}

namespace
{
float HealthRate(std::uint32_t rank)
{
    switch (rank)
    {
        case CREATURE_ELITE_NORMAL:
            return sWorld->getRate(RATE_CREATURE_NORMAL_HP);
        case CREATURE_ELITE_RAREELITE:
            return sWorld->getRate(RATE_CREATURE_ELITE_RAREELITE_HP);
        case CREATURE_ELITE_WORLDBOSS:
            return sWorld->getRate(RATE_CREATURE_ELITE_WORLDBOSS_HP);
        case CREATURE_ELITE_RARE:
            return sWorld->getRate(RATE_CREATURE_ELITE_RARE_HP);
        default:
            return sWorld->getRate(RATE_CREATURE_ELITE_ELITE_HP);
    }
}

std::optional<std::uint8_t> BudgetLevel(Creature* creature)
{
    if (!Eligible(creature))
        return std::nullopt;
    Runtime const* previous = creature->CustomData.Get<Runtime>(RuntimeKey);
    if (previous && previous->entry == creature->GetEntry())
        return previous->budget.level;
    std::uint32_t zoneId = previous ? previous->zone.zone : creature->GetZoneId();
    if (TempSummon const* summon = creature->ToTempSummon())
    {
        Unit const* summoner = summon->GetSummonerUnit();
        if (Runtime const* state = State(summoner))
            zoneId = state->zone.zone;
    }
    auto const zone = Zones.find(zoneId);
    if (zone == Zones.end() || zone->second.map != creature->GetMapId())
        return std::nullopt;
    auto const budget = Budgets.find({ zoneId, creature->GetEntry() });
    if (budget == Budgets.end())
    {
        creature->CustomData.Erase(RuntimeKey);
        return std::nullopt;
    }
    Runtime& state = *creature->CustomData.GetDefault<Runtime>(RuntimeKey);
    state.entry = creature->GetEntry();
    state.zone = zone->second;
    state.budget = budget->second;
    return state.budget.level;
}
}

void ZoneScaling::SelectLevel(Creature* creature, std::uint8_t& level)
{
    if (std::optional<std::uint8_t> const budget = BudgetLevel(creature))
        level = *budget;
}

void ZoneScaling::SelectOutdoorLevel(Creature* creature, std::uint8_t& level)
{
    bool const capped = LevelCapped(creature);
    bool const highRank = capped && IsHighRank(creature->GetCreatureTemplate()->rank,
        creature->HasNpcFlag(UNIT_NPC_FLAG_QUESTGIVER) && creature->HasUnitFlag(UNIT_FLAG_IMMUNE_TO_PC));
    std::optional<std::uint8_t> const budget = BudgetLevel(creature);
    if (capped && !budget)
        creature->CustomData.GetDefault<Fallback>(FallbackKey)->originalLevel = level;
    level = OutdoorLevel(level, capped, highRank, budget);
}

namespace
{
std::uint32_t StockHealth(CreatureTemplate const* info, std::uint8_t level)
{
    CreatureBaseStats const* stats = sObjectMgr->GetCreatureBaseStats(level, info->unit_class);
    std::uint32_t const own = stats->BaseHealth[info->expansion];
    bool const placeholder = ZoneScaling::HasPlaceholderHealth(info->expansion, own,
        stats->BaseHealth[ZoneScaling::WrathExpansion - 1]);
    return ZoneScaling::RatedHealth(placeholder ? stats->BaseHealth[ZoneScaling::WrathExpansion - 1] : own,
        info->ModHealth, HealthRate(info->rank));
}
}

std::optional<ZoneScaling::FallbackHealth> ZoneScaling::UnbudgetedHealth(Creature* creature)
{
    if (!LevelCapped(creature) || State(creature))
        return std::nullopt;
    Fallback& fallback = *creature->CustomData.GetDefault<Fallback>(FallbackKey);
    fallback.zone = creature->GetZoneId();
    CreatureTemplate const* info = creature->GetCreatureTemplate();
    if (fallback.zone && !Zones.count(fallback.zone))
    {
        std::uint8_t const original = fallback.originalLevel ? fallback.originalLevel :
            std::max(info->minlevel, info->maxlevel);
        return FallbackHealth{ HellfireHealth(info->rank, StockHealth(info, original)), true };
    }
    CreatureBaseStats const* stats = sObjectMgr->GetCreatureBaseStats(creature->GetLevel(), info->unit_class);
    if (!HasPlaceholderHealth(info->expansion, stats->BaseHealth[WrathExpansion], stats->BaseHealth[WrathExpansion - 1]))
        return std::nullopt;
    return FallbackHealth{ StockHealth(info, creature->GetLevel()), false };
}

bool ZoneScaling::FallbackZoneChanged(Creature const* creature)
{
    if (!LevelCapped(creature) || State(creature))
        return false;
    Fallback const* recorded = creature->CustomData.Get<Fallback>(FallbackKey);
    return !recorded || recorded->zone != creature->GetZoneId();
}

std::optional<std::uint32_t> ZoneScaling::Health(Creature const* creature)
{
    if (Runtime const* state = State(creature))
        return Health(state->zone, state->budget);
    return std::nullopt;
}

float ZoneScaling::MeleeMultiplier(Unit const* attacker)
{
    if (Runtime const* state = State(attacker))
        return Melee(state->zone, state->budget);
    return 1.0f;
}

float ZoneScaling::SpellMultiplier(Unit const* attacker)
{
    if (Runtime const* state = State(attacker))
        return Spell(state->zone, state->budget);
    return 1.0f;
}

bool ZoneScaling::IsReputationItem(std::uint32_t entry)
{
    return ReputationItems.count(entry) != 0;
}

bool ZoneScaling::OwnsItem(std::uint32_t entry)
{
    return Items.count(entry) != 0 || DungeonRescale::OwnsItem(entry) || ProfessionRescale::OwnsItem(entry);
}

std::optional<std::uint32_t> ZoneScaling::ItemPower(std::uint32_t entry, bool pvp)
{
    if (auto const power = ProfessionRescale::ItemPower(entry, pvp))
        return power;
    if (auto const power = DungeonRescale::ItemPower(entry, pvp))
        return power;
    if (auto const rune = ItemScaling::RuneRecordOf(entry); rune && ReputationItems.count(rune->baseEntry))
        entry = rune->baseEntry;
    auto const item = Items.find(entry);
    return item == Items.end() ? std::nullopt :
        std::optional<std::uint32_t>(pvp ? item->second.second : item->second.first);
}

void ZoneScaling::NormalizeProperty(Item* item)
{
    ProfessionRescale::NormalizeProperty(item);
    if (item && ProfessionRescale::OwnsItem(item->GetEntry()))
        return;
    DungeonRescale::NormalizeProperty(item);
    if (item && DungeonRescale::OwnsItem(item->GetEntry()))
        return;
    if (!item || item->GetItemRandomPropertyId() <= 0)
        return;
    auto const property = Properties.find({ item->GetEntry(), item->GetItemRandomPropertyId() });
    if (property != Properties.end() && property->second != item->GetItemRandomPropertyId())
        item->SetItemRandomProperties(property->second);
}
