# Account material storage

Every account has one material store shared by all of its characters. Spell reagent costs that the caster's
bags cannot cover are paid from it, so enchanting (and any other spell that uses an accepted material as a
reagent) works without the materials in the bags.

## What it accepts

`CoA.MaterialStorage.Subclasses` lists the Trade Goods (class 7) subclasses accepted; the default `12` is
Enchanting. An item must also stack (`stackable > 1`), never bind, have no duration, and be neither conjured nor
openable. With the default this accepts dusts, essences, shards and crystals (146 items in the production world
database on 2026-12-09) and leaves out rods, which recipes need as tools, and bound quest items. Deposits skip
stacks that are soulbound, refundable, wrapped, in a trade window or enchanted.

## Using it

| Command | Effect |
|---|---|
| `.materials` | lists the stored materials in chat |
| `.materials deposit` | moves every accepted stack from the backpack and bags into storage |
| `.materials withdraw <item> [count]` | moves `count` (default one stack) of an item link or id back into the bags |

Clients with the hot-patch channel (`docs/coa/client-hot-patch.md`) also get, 5 seconds after login:

- `/materials` (or `/mats`) and a **Materials** button on the trade skill window, which open a window listing the
  stored materials. **Deposit All** deposits; clicking a row withdraws a stack, shift-clicking withdraws one.
- Trade skill counts that include storage: reagent counts show bags plus storage, and recipes paid from storage
  are craftable.

## How reagents are paid

`Spell::CheckItems` accepts a reagent when bags plus storage hold the cost. `Spell::TakeReagents` takes from the
bags first and the rest from storage (`src/server/game/Spells/CoASpellReagentSource.h`, implemented in
`src/server/coa/CoAMaterialStorage.cpp`). Totem and tool requirements still need the item in the bags.

Only spell reagents draw from storage. Vendors (extended costs), quest objectives, trades, mail and NPC scripts
still count the bags only; withdraw first for those. Bot sessions never use storage.

## Storage and persistence

Rows live in `acore_characters.coa_material_storage` (`account`, `item`, `count`). An account's rows are loaded
when its first character logs in and dropped from memory when its last one logs out. Deposits and withdrawals save
the character's inventory and the changed rows in one transaction; reagent use writes the changed row at once.

## Addon protocol

Prefix `COAMATS`, a whisper to self in `LANG_ADDON`. The client sends `LIST`, `DEPOSIT` or
`WITHDRAW <item> <count>` (count 0 means one stack). The server answers `BEGIN`, then `I id:count,id:count…`
bodies of at most 240 characters, then `END`, and repeats that after every change.

Regressions: `apps/coa-tests/material_storage` (eligibility, bag-first split, protocol, schema and wiring) and
the gameplay scenario `material-storage-enchanting`.
