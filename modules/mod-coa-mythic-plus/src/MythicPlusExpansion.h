#ifndef COA_MYTHIC_PLUS_EXPANSION_H
#define COA_MYTHIC_PLUS_EXPANSION_H

#include <algorithm>
#include <array>
#include <cstdint>
#include <map>
#include <optional>
#include <string_view>
#include <utility>

namespace CoaMythicPlus::Expansion
{
    constexpr std::uint32_t Count = 3;

    constexpr float MagicMultiplier(std::uint32_t expansion, std::uint32_t level, float original)
    {
        if ((expansion != 1 && expansion != 2) || level <= 4)
            return original;

        // Interpolate total damage percentages and continue the last slope above +25.
        struct Point
        {
            std::uint32_t level;
            float percent;
        };
        constexpr Point curve[] = {
            {4, 128}, {7, 150}, {10, 175}, {12, 190}, {15, 210}, {18, 230}, {20, 245}, {25, 280}
        };
        auto upper = std::begin(curve) + 1;
        while (upper + 1 != std::end(curve) && level > upper->level)
            ++upper;
        auto const& lower = *(upper - 1);
        float const percent = lower.percent + (upper->percent - lower.percent) *
            (level - lower.level) / (upper->level - lower.level);
        return std::min(original, percent / 100.0f);
    }

    constexpr std::uint32_t AffixTier(std::uint32_t expansion)
    {
        return std::min(expansion, 1u);
    }

    constexpr bool InKeyPool(std::uint32_t dungeonExpansion, std::uint32_t encountersRequired,
        std::uint32_t expansion, std::uint32_t maxExpansion)
    {
        return dungeonExpansion == expansion && expansion <= maxExpansion && encountersRequired < 20;
    }

    constexpr std::string_view Name(std::uint32_t expansion)
    {
        constexpr std::array<std::string_view, Count> names = { "Classic", "TBC", "WotLK" };
        return expansion < Count ? names[expansion] : std::string_view{};
    }

    constexpr std::optional<std::uint32_t> Parse(std::string_view name)
    {
        auto lower = [](char c) { return c >= 'A' && c <= 'Z' ? c + ('a' - 'A') : c; };
        for (std::uint32_t expansion = 0; expansion < Count; ++expansion)
            if (std::ranges::equal(name, Name(expansion), {}, lower, lower))
                return expansion;
        return std::nullopt;
    }

    struct CoinItems
    {
        std::uint32_t classic, tbc, wotlk;

        constexpr std::uint32_t For(std::uint32_t expansion) const
        {
            if (expansion == 0)
                return classic;
            return expansion == 1 ? tbc : wotlk;
        }
    };

    class CacheLadders
    {
    public:
        void Set(std::uint32_t expansion, std::uint32_t level, std::uint32_t cache)
        {
            auto const [entry, inserted] = _levels.try_emplace({ expansion, level }, cache);
            if (inserted)
                _expansions.try_emplace(entry->second, expansion);
        }

        std::uint32_t Get(std::uint32_t expansion, std::uint32_t level, std::uint32_t topLevel) const
        {
            auto const entry = _levels.find({ expansion, std::clamp(level, 1u, topLevel) });
            return entry == _levels.end() ? 0 : entry->second;
        }

        std::optional<std::uint32_t> ExpansionOf(std::uint32_t cache) const
        {
            auto const entry = _expansions.find(cache);
            return entry == _expansions.end() ? std::nullopt : std::optional{ entry->second };
        }

        void Clear()
        {
            _levels.clear();
            _expansions.clear();
        }

    private:
        std::map<std::pair<std::uint32_t, std::uint32_t>, std::uint32_t> _levels;
        std::map<std::uint32_t, std::uint32_t> _expansions;
    };

    struct PendingKeys
    {
        void Queue(std::uint32_t expansion, std::uint32_t item) { _items.at(expansion) = item; }

        std::optional<std::uint32_t> Take(std::uint32_t expansion)
        {
            return std::exchange(_items.at(expansion), std::nullopt);
        }

        bool Empty() const { return std::ranges::none_of(_items, [](auto const& item) { return item.has_value(); }); }

    private:
        std::array<std::optional<std::uint32_t>, Count> _items;
    };
}

#endif
