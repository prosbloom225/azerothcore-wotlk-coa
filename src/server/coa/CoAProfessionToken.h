/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */

#ifndef COA_PROFESSION_TOKEN_H
#define COA_PROFESSION_TOKEN_H

#include "SharedDefines.h"
#include <cstdint>

class Item;
class Player;

namespace ProfessionToken
{
struct Rune
{
    std::uint32_t Entry;
    std::uint32_t TargetLevel;
};

Rune const* FindRune(std::uint32_t entry);
std::uint32_t CraftedBase(std::uint32_t entry);
bool IsEligibleCraft(Item const* item);
SpellCastResult Apply(Player* player, Item* rune, Item* target);
}

#endif
