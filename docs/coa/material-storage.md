# Account material storage

Every account has one material store shared by all of its characters. Materials stay in storage instead of the
bags; when a character crafts, the reagents its bags lack for that craft move from storage into the bags just
before the cast, which uses them up.

## What it accepts

`CoA.MaterialStorage.Subclasses` lists the Trade Goods (class 7) subclasses accepted. The default
`1,4,5,6,7,8,9,10,11,12,13` covers every profession's materials:

| Subclass | Materials | Accepted items (production world database, 2026-12-09) |
|---|---|---|
| 1 Parts | blasting powder, tubes, bolts | 90 |
| 4 Jewelcrafting | wire, settings, cut low-level gems | 21 |
| 5 Cloth | cloth and threads | 173 |
| 6 Leather | leather and hides | 171 |
| 7 Metal & Stone | ore, bars, stone | 192 |
| 8 Meat | cooking ingredients | 312 |
| 9 Herb | herbs | 171 |
| 10 Elemental | elementals, cores, motes | 69 |
| 11 Other | dyes, spices, venom sacs, vials | 165 |
| 12 Enchanting | dusts, essences, shards, crystals | 146 |
| 13 Materials | CoA shafts, fibers, pages | 47 |

Explosives (2), devices such as scopes (3), vellums and oils (14, 15) and generic trade goods (0) are used rather
than crafted with and stay out. An item must also stack (`stackable > 1`), never bind, have no duration, and be
neither conjured nor openable, which leaves out tools such as enchanting rods and bound quest items. Deposits skip
stacks that are soulbound, refundable, wrapped, in a trade window or enchanted. Deposit All takes every accepted
stack, including cloth or meat a player keeps for a quest turn-in; withdraw it again for those.

## Using it

| Command | Effect |
|---|---|
| `.materials` | lists the stored materials in chat |
| `.materials deposit` | moves every accepted stack from the backpack and bags into storage |
| `.materials withdraw <item> [count]` | moves `count` (default one stack) of an item link or id back into the bags |
| `.materials prepare <spell> [times]` | moves what a known recipe lacks for `times` crafts (1 to 100) into the bags |

Clients with the hot-patch channel (`docs/coa/client-hot-patch.md`) also get, 5 seconds after login:

- `/materials` (or `/mats`) and a **Materials** button on the trade skill window, which open a window listing the
  stored materials. **Deposit All** deposits; clicking a row withdraws a stack, shift-clicking withdraws one.
  - **Search** filters by item name (case-insensitive, as you type; Escape clears it).
  - The **professions** dropdown has **All** (the default) and a checkable entry per profession whose recipes use a
    reagent. Checking professions shows the materials any checked profession uses; checking **All**, or unchecking
    every profession, shows everything. Materials no recipe uses appear only under **All**.
  - **Sort by** orders the list **Alphabetical** (the default) or by **Quantity**, largest first.
- Trade skill counts that include storage: reagent counts show bags plus storage, and recipes storage can supply
  are craftable. Only the recipes on screen and the selected one count storage in the list.
- The interface Lua never reads the client's item cache (`GetItemInfo`, `GetTradeSkillReagentItemLink`,
  `GetTradeSkillNumReagents`). With a cold item cache, those lookups froze the client when a profession opened and
  left the material storage window with question-mark icons. The server sends each stored item's name and quality
  and, when a profession opens, the reagents of its recipes; icons come from `GetItemIcon`, bag counts from
  `GetItemCount` and the recipe from `GetTradeSkillRecipeLink`.
- Crafting from storage: Create, Create All and Enchant ask the server to prepare the craft when the bags are short
  and storage covers it, then continue the craft once the reagents arrive (within 5 seconds).

## Why crafts prepare instead of paying from storage

The 3.3.5 client checks the bags for reagents before it sends a craft and shows "Missing reagent" without asking
the server, so storage cannot pay a reagent cost directly. The client Lua therefore wraps `DoTradeSkill`: when the
bags lack a reagent that bags plus storage cover, it sends `PREPARE`, waits for the reagents to reach the bags and
calls the original `DoTradeSkill`. The engine's reagent checks are unchanged.

Prepared reagents stay in the bags whether or not the craft uses them (a cancelled targeting cursor, a failed
cast); deposit them again to store them.

Only crafts started from the trade skill window prepare. Vendors (extended costs), quest objectives, trades, mail,
NPC scripts and macros casting a recipe still need the items in the bags; withdraw first for those. Clients without
the hot-patch channel can craft after `.materials prepare`. Bot sessions never use storage.

## Storage and persistence

Rows live in `acore_characters.coa_material_storage` (`account`, `item`, `count`). An account's rows are loaded
when its first character logs in and dropped from memory when its last one logs out. Deposits and withdrawals save
the character's inventory and the changed rows in one transaction.

## Addon protocol

Prefix `COAMATS`, a whisper to self in `LANG_ADDON`. The client sends `LIST`, `DEPOSIT`,
`WITHDRAW <item> <count>` (count 0 means one stack), `PREPARE <spell> <times>` or `RECIPES <skill>`. The server
answers `BEGIN`, then `P skill:name,…` bodies listing the professions, then `I id:count:professions,…` bodies, then
`N id:quality:name,…` bodies naming the stored items in the player's locale, each at most 240 characters, then
`END`, and repeats that after every change; it answers `PREPARE` with `READY <spell>` after moving the reagents.
It answers `RECIPES <skill>` with `R spell:item:count:item:count…,…` bodies, the reagents in the client's order, for
that skill line's recipes that take a storable reagent (skill 0: every profession), then `RECIPES <skill>`. The
client asks once per profession when its trade skill window opens, matching the window's title to the `P` names and
falling back to 0 when none matches. `professions` is a bit mask over the `P` list in order (bit 0 is its first entry). The server
builds that list at startup from every profession and secondary skill line (SkillLineAbility.dbc) whose recipes take
reagents, sorted by name, and logs `Material storage: N professions use M reagent items`.

Regressions: `apps/coa-tests/material_storage` (eligibility, bag-first split, protocol, schema, client Lua and
wiring) and the gameplay scenario `material-storage-enchanting`.
