/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */

#ifndef COA_PROFESSION_TOKEN_H
#define COA_PROFESSION_TOKEN_H

#include "SharedDefines.h"
#include <cstdint>
#include <string>

class Item;
class Player;

namespace ProfessionToken
{
struct Rune
{
    std::uint32_t Entry;
    std::uint32_t TargetLevel;
};

std::uint32_t DifficultyRune(std::uint32_t mapId, std::uint32_t itemId, std::uint32_t spawnMode);
Rune const* FindRune(std::uint32_t entry);
std::uint32_t CraftedBase(std::uint32_t entry);
bool IsEligibleEntry(std::uint32_t entry);
bool IsEligibleCraft(Item const* item);
void AppendRuneLine(std::uint32_t entry, std::string& description);
SpellCastResult Apply(Player* player, Item* rune, Item* target);
}

#endif
