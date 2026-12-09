/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */
#ifndef COA_SPELL_REAGENT_SOURCE_H
#define COA_SPELL_REAGENT_SOURCE_H

#include "Define.h"

class Player;

// Lets an account-wide material store pay the part of a spell's reagent cost the caster's bags lack.
// Covers answers whether bags plus store hold `needed`; Take removes the store's share and returns
// how many the bags must still pay.
struct CoASpellReagentSource
{
    bool (*Covers)(Player* player, uint32 itemId, uint32 inBags, uint32 needed) = nullptr;
    uint32 (*Take)(Player* player, uint32 itemId, uint32 inBags, uint32 needed) = nullptr;
};

inline CoASpellReagentSource& GetCoASpellReagentSource()
{
    static CoASpellReagentSource source;
    return source;
}

#endif
