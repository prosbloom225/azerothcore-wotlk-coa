/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */
#ifndef COA_ITEM_REPLACEMENT_H
#define COA_ITEM_REPLACEMENT_H

#include "Define.h"

class Item;
class Player;

namespace ItemReplacement
{
bool Replace(Player* player, Item* item, uint32 entry);
}

#endif
