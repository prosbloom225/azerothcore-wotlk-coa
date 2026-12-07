/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */
#ifndef COA_ITEM_REPLACEMENT_H
#define COA_ITEM_REPLACEMENT_H

#include "Define.h"

class Item;
class Player;

namespace ItemReplacement
{
enum class RandomStats
{
    Keep,
    Rescale
};

bool Replace(Player* player, Item* item, uint32 entry, RandomStats stats);
}

#endif
