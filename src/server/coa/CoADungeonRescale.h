/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */
#ifndef COA_DUNGEON_RESCALE_H
#define COA_DUNGEON_RESCALE_H

#include <cstdint>
#include <optional>

class Creature;
class Map;
class Item;
class Unit;
class SpellInfo;
struct Loot;

namespace DungeonRescale
{
constexpr float HeroicTrashBudget(float normal, float heroic, float mythic)
{
    return heroic >= mythic && mythic > normal ? (normal + mythic) / 2.0f : heroic;
}

constexpr float TrashSpellBudget(float averageHit, float normalBudget, float modeBudget)
{
    constexpr float normalThreshold = 400.0f;
    constexpr float headroom = 2.0f * normalThreshold;
    float const normal = averageHit * normalBudget;
    if (normal <= normalThreshold)
        return modeBudget;
    float const excess = normal - normalThreshold;
    float const softened = normalThreshold + headroom * excess / (headroom + excess);
    return modeBudget * softened / normal;
}

void Load();
[[nodiscard]] bool OwnsItem(std::uint32_t entry);
[[nodiscard]] std::optional<std::uint32_t> ItemPower(std::uint32_t entry, bool pvp);
bool ApplyLoot(Loot& loot, Map const* map);
void NormalizeProperty(Item* item);
[[nodiscard]] bool Contains(std::uint32_t map);
[[nodiscard]] bool Owns(Unit const* unit);
[[nodiscard]] bool FixedMap(Map const* map);
[[nodiscard]] std::optional<std::uint32_t> Health(Creature const* creature);
void SelectLevel(Creature* creature, std::uint8_t& level);
[[nodiscard]] float MeleeMultiplier(Unit const* attacker);
[[nodiscard]] float SpellMultiplier(Unit const* attacker, SpellInfo const* spell, bool periodic);
}

#endif
