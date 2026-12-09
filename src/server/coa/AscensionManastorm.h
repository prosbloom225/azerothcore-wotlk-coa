/*
 * Copyright (C) 2016+ AzerothCore <www.azerothcore.org>, released under GNU AGPL v3 license: https://github.com/azerothcore/azerothcore-wotlk/blob/master/LICENSE-AGPL3
 */
#ifndef ASCENSION_MANASTORM_H
#define ASCENSION_MANASTORM_H

#include <cstdint>

namespace Ascension::Manastorm
{
    inline constexpr std::uint32_t ClassicMaterialsCache = 1478051;
    inline constexpr std::uint32_t GearCache = 1478052;
    inline constexpr std::uint32_t OutlandMaterialsCache = 1478053;
    inline constexpr std::uint32_t NorthrendMaterialsCache = 1478054;

    constexpr bool IsExpansionMaterialsCache(std::uint32_t entry)
    {
        return entry == OutlandMaterialsCache || entry == NorthrendMaterialsCache;
    }

    constexpr bool IsMaterialsCache(std::uint32_t entry)
    {
        return entry == ClassicMaterialsCache || IsExpansionMaterialsCache(entry);
    }

    constexpr bool IsBonusCache(std::uint32_t entry)
    {
        return entry == GearCache || IsMaterialsCache(entry);
    }

    constexpr std::uint32_t MaterialsCacheForDepth(std::uint32_t depth)
    {
        if (depth >= 400)
            return NorthrendMaterialsCache;
        if (depth >= 300)
            return OutlandMaterialsCache;
        return 0;
    }
}

void AddAscensionManastormItemScripts();

#endif
