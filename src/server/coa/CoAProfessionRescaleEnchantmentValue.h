/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */
#ifndef COA_PROFESSION_RESCALE_ENCHANTMENT_VALUE_H
#define COA_PROFESSION_RESCALE_ENCHANTMENT_VALUE_H

#include <algorithm>
#include <cstdint>
#include <optional>

namespace ProfessionRescale
{
constexpr std::uint32_t EnchantmentLevelCap = 60;

enum class EnchantmentEffect : std::uint32_t
{
    CombatSpell = 1,
    EquipSpell = 3,
    UseSpell = 7,
};

struct LevelScaledSpell
{
    std::uint32_t baseLevel;
    std::uint32_t spellLevel;
    std::uint32_t maxLevel;
};

inline bool CastsSpell(std::uint32_t enchantmentEffect)
{
    return enchantmentEffect == std::uint32_t(EnchantmentEffect::CombatSpell) ||
        enchantmentEffect == std::uint32_t(EnchantmentEffect::EquipSpell) ||
        enchantmentEffect == std::uint32_t(EnchantmentEffect::UseSpell);
}

inline std::optional<std::int32_t> TopLevelBasePoints(LevelScaledSpell const& spell, std::int32_t basePoints,
    float pointsPerLevel)
{
    std::uint32_t const firstLevel = std::max(spell.baseLevel, spell.spellLevel);
    if (pointsPerLevel == 0.0f || spell.maxLevel <= EnchantmentLevelCap || spell.maxLevel <= firstLevel)
        return std::nullopt;
    std::int32_t const levels = std::int32_t(spell.maxLevel - firstLevel);
    return basePoints + std::int32_t(levels * pointsPerLevel);
}
}

#endif
