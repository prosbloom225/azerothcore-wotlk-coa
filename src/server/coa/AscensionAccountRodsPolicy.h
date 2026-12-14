#ifndef ASCENSION_ACCOUNT_RODS_POLICY_H
#define ASCENSION_ACCOUNT_RODS_POLICY_H

#include <bit>
#include <cstdint>
#include <unordered_map>
#include <vector>

namespace CoAAccountRecipes
{
    constexpr uint32_t RodBlock = 0x1FF0;
    constexpr uint32_t RodBaseBit = 0x10;

    [[nodiscard]] constexpr uint32_t RodPart(uint32_t categoryMask)
    {
        return (categoryMask & RodBaseBit) ? categoryMask & RodBlock : 0;
    }

    [[nodiscard]] constexpr bool IsPlainRod(uint32_t categoryMask)
    {
        return RodPart(categoryMask) != 0 && (categoryMask & ~RodBlock) == 0;
    }

    [[nodiscard]] constexpr bool CoversRod(uint32_t held, uint32_t required)
    {
        return required != 0 && (held & required) == required;
    }

    struct Rod
    {
        uint32_t item = 0;
        uint32_t mask = 0;
        uint32_t skill = 0;
        uint32_t rank = 0;
    };

    class RodLadder
    {
    public:
        void AddItem(uint32_t item, uint32_t categoryMask, uint32_t skill, uint32_t rank)
        {
            uint32_t const rod = RodPart(categoryMask);
            if (rod == 0)
                return;

            _carriers[item] = rod;
            if (IsPlainRod(categoryMask))
                _rods.push_back({ item, rod, skill, rank });
        }

        [[nodiscard]] uint32_t RodOf(uint32_t item) const
        {
            auto itr = _carriers.find(item);
            return itr == _carriers.end() ? 0 : itr->second;
        }

        [[nodiscard]] std::unordered_map<uint32_t, uint32_t> const& Carriers() const { return _carriers; }

        template <typename SkillValue>
        [[nodiscard]] Rod const* Best(uint32_t unlocked, SkillValue&& skillValue) const
        {
            Rod const* best = nullptr;
            for (Rod const& rod : _rods)
            {
                if (!CoversRod(unlocked, rod.mask))
                    continue;

                if (rod.skill != 0 && skillValue(rod.skill) < rod.rank)
                    continue;

                if (!best || std::popcount(rod.mask) > std::popcount(best->mask) ||
                    (rod.mask == best->mask && rod.item < best->item))
                    best = &rod;
            }
            return best;
        }

        [[nodiscard]] std::size_t Size() const { return _rods.size(); }

    private:
        std::vector<Rod> _rods;
        std::unordered_map<uint32_t, uint32_t> _carriers;
    };
}

#endif
