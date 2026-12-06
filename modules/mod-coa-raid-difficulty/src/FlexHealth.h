/*
 * Shared player count for flex-scaled content: non-GM players currently in
 * the instance, clamped to 5..25 players. See FlexHealth.cpp for
 * why (boss health scaling); other flex-by-raid-size mechanics (Sacrificial
 * Chains' chained-player count) reuse the same clamp rather than recompute it.
 */

#ifndef COA_FLEX_HEALTH_H
#define COA_FLEX_HEALTH_H

#include "Define.h"

#include <algorithm>

class Map;

namespace coa_flex
{
    constexpr uint32 FLEX_MIN_PLAYERS = 5;
    constexpr uint32 FLEX_MAX_PLAYERS = 25;

    constexpr uint32 ClampRaidSize(uint32 players)
    {
        return std::clamp(players, FLEX_MIN_PLAYERS, FLEX_MAX_PLAYERS);
    }

    uint32 CountPlayers(Map* map);
    uint32 CountHealthPlayers(Map* map);
}

#endif
