# Account material storage

Every account has one material store shared by all of its characters. Materials stay in storage instead of the
bags; when a character crafts, the reagents its bags lack for that craft move from storage into the bags just
before the cast, which uses them up.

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
| `.materials prepare <spell> [times]` | moves what a known recipe lacks for `times` crafts (1 to 100) into the bags |
| `.materials settle` | returns prepared reagents that no craft used to storage |

Clients with the hot-patch channel (`docs/coa/client-hot-patch.md`) also get, 5 seconds after login:

- `/materials` (or `/mats`) and a **Materials** button on the trade skill window, which open a window listing the
  stored materials. **Deposit All** deposits; clicking a row withdraws a stack, shift-clicking withdraws one.
- Trade skill counts that include storage: reagent counts show bags plus storage, and recipes storage can supply
  are craftable.
- Crafting from storage: Create, Create All and Enchant ask the server to prepare the craft when the bags are short
  and storage covers it, then continue the craft once the reagents arrive (within 5 seconds).

## Why crafts prepare instead of paying from storage

The 3.3.5 client checks the bags for reagents before it sends a craft and shows "Missing reagent" without asking
the server, so storage cannot pay a reagent cost directly. The client Lua therefore wraps `DoTradeSkill`: when the
bags lack a reagent that bags plus storage cover, it sends `PREPARE`, waits for the reagents to reach the bags and
calls the original `DoTradeSkill`. The engine's reagent checks are unchanged.

The server records, per character and item, how many it moved and how many the bags held before. Once no
targeting cursor and no cast has been active for 1.5 seconds (the craft finished, failed or was cancelled at the
targeting cursor), the client sends `SETTLE`, and the server returns `min(moved, bags now - bags before)` to
storage, so the character's own reagents stay in the bags. Logout settles too.

Only crafts started from the trade skill window prepare. Vendors (extended costs), quest objectives, trades, mail,
NPC scripts and macros casting a recipe still need the items in the bags; withdraw first for those. Clients without
the hot-patch channel can craft after `.materials prepare`. Bot sessions never use storage.

## Storage and persistence

Rows live in `acore_characters.coa_material_storage` (`account`, `item`, `count`). An account's rows are loaded
when its first character logs in and dropped from memory when its last one logs out. Deposits and withdrawals save
the character's inventory and the changed rows in one transaction.

## Addon protocol

Prefix `COAMATS`, a whisper to self in `LANG_ADDON`. The client sends `LIST`, `DEPOSIT`,
`WITHDRAW <item> <count>` (count 0 means one stack), `PREPARE <spell> <times>` or `SETTLE`. The server answers
`BEGIN`, then `I id:count,id:count…` bodies of at most 240 characters, then `END`, and repeats that after every
change; it answers `PREPARE` with `READY <spell>` after moving the reagents.

Regressions: `apps/coa-tests/material_storage` (eligibility, bag-first split, protocol, schema, client Lua and
wiring) and the gameplay scenario `material-storage-enchanting`.
