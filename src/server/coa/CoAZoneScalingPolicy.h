/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */
#ifndef COA_ZONE_SCALING_POLICY_H
#define COA_ZONE_SCALING_POLICY_H

#include <algorithm>
#include <cmath>
#include <cstdint>
#include <limits>
#include <optional>

namespace ZoneScaling
{
inline constexpr bool HasOutdoorLevelCap(std::uint32_t map)
{
    return map == 530 || map == 571;
}

inline constexpr std::uint8_t CapOutdoorLevel(std::uint8_t level, bool highRank)
{
    return std::min<std::uint8_t>(level, highRank ? 63 : 60);
}

inline constexpr std::uint32_t EliteRank = 1;
inline constexpr std::uint32_t RareEliteRank = 2;
inline constexpr std::uint32_t WorldBossRank = 3;
inline constexpr std::uint32_t RareRank = 4;

inline constexpr bool IsHighRank(std::uint32_t rank, bool friendlyQuestGiver)
{
    return rank >= EliteRank && rank <= RareRank && !friendlyQuestGiver;
}

inline constexpr std::uint8_t OutdoorLevel(std::uint8_t level, bool capped, bool highRank,
    std::optional<std::uint8_t> budget)
{
    return budget ? *budget : capped ? CapOutdoorLevel(level, highRank) : level;
}

inline constexpr std::uint32_t WrathExpansion = 2;

inline constexpr bool HasPlaceholderHealth(std::uint32_t expansion, std::uint32_t wrathBase, std::uint32_t burningBase)
{
    return expansion == WrathExpansion && wrathBase <= 1 && burningBase > 1;
}

inline std::uint32_t RatedHealth(std::uint32_t base, float modHealth, float rate)
{
    return std::uint32_t(float(std::max<std::uint32_t>(1, std::uint32_t(std::ceil(base * modHealth)))) * rate);
}

inline constexpr std::uint32_t HellfireOrdinaryMultiplier = 10;
inline constexpr std::uint32_t HellfireEliteHealth = 1000000;
inline constexpr std::uint32_t HellfireRareHealth = 300000;
inline constexpr std::uint32_t HellfireWorldBossHealth = 3600000;

struct FallbackHealth
{
    std::uint32_t health = 0;
    bool final = false;
};

inline constexpr FallbackHealth HellfireHealth(std::uint32_t rank, std::uint32_t ratedBase)
{
    switch (rank)
    {
        case EliteRank:
        case RareEliteRank:
            return { HellfireEliteHealth, true };
        case WorldBossRank:
            return { HellfireWorldBossHealth, true };
        case RareRank:
            return { HellfireRareHealth, true };
        default:
            return { std::uint32_t(std::min<std::uint64_t>(std::uint64_t(ratedBase) * HellfireOrdinaryMultiplier,
                std::numeric_limits<std::uint32_t>::max())), false };
    }
}

struct Definition
{
    std::uint32_t zone = 0;
    std::uint32_t map = 0;
    std::uint32_t order = 0;
    float healthStep = 0.2f;
    float damageStep = 0.2f;
};

struct Budget
{
    std::uint8_t level = 60;
    std::uint32_t health = 100000;
    float melee = 1.0f;
    float spell = 1.0f;
};

inline bool Valid(Definition const& zone)
{
    return zone.zone && std::isfinite(zone.healthStep) && std::isfinite(zone.damageStep) &&
        zone.healthStep >= 0.0f && zone.damageStep >= 0.0f &&
        1.0 + double(zone.order) * zone.healthStep <= std::numeric_limits<float>::max() &&
        1.0 + double(zone.order) * zone.damageStep <= std::numeric_limits<float>::max();
}

inline bool Valid(Budget const& budget)
{
    return budget.level && budget.level <= 63 && budget.health && std::isfinite(budget.melee) &&
        std::isfinite(budget.spell) && budget.melee > 0.0f && budget.spell > 0.0f;
}

inline float Factor(std::uint32_t order, float step)
{
    return 1.0f + float(order) * step;
}

inline std::uint32_t Health(Definition const& zone, Budget const& budget)
{
    double const value = double(budget.health) * Factor(zone.order, zone.healthStep);
    return std::uint32_t(std::clamp(std::round(value), 1.0, double(std::numeric_limits<std::uint32_t>::max())));
}

inline float Melee(Definition const& zone, Budget const& budget)
{
    return budget.melee * Factor(zone.order, zone.damageStep);
}

inline float Spell(Definition const& zone, Budget const& budget)
{
    return budget.spell * Factor(zone.order, zone.damageStep);
}
}

#endif
