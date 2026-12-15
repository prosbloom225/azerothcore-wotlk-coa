/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */
#ifndef AZEROTHCORE_ASCENSION_RACE_COSMETIC_H
#define AZEROTHCORE_ASCENSION_RACE_COSMETIC_H

#include "AscensionCreaturePreset.h"
#include "Define.h"

class Player;
class WorldPacket;

namespace AscensionRaceCosmetic
{
void Apply(Player* player, uint32 presetEntry);
void Clear(Player* player);
[[nodiscard]] bool HasForeignModel(Player const* player);
[[nodiscard]] bool IsActive(Player const* player);
[[nodiscard]] uint32 ActiveDisplay(Player const* player);
[[nodiscard]] CreatureDisplayPreset BuildLook(Player const* player);
[[nodiscard]] WorldPacket LookPacket(Player const* player);
void MarkGearChanged(Player const* player);
void FlushGear(Player* player);
}

#endif
