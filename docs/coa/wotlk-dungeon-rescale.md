# Wrath dungeon rescale

The sixteen Wrath five-player dungeons join the Burning Crusade dungeons as level-60 endgame dungeons, on the same
tier: the same equipment item levels, combat ratios, keystone ladder, caches and currency.

| Map | Dungeon | Map | Dungeon |
|---:|---|---:|---|
| 574 | Utgarde Keep | 602 | Halls of Lightning |
| 575 | Utgarde Pinnacle | 604 | Gundrak |
| 576 | The Nexus | 608 | The Violet Hold |
| 578 | The Oculus | 619 | Ahn'kahet: The Old Kingdom |
| 595 | The Culling of Stratholme | 632 | The Forge of Souls |
| 599 | Halls of Stone | 650 | Trial of the Champion |
| 600 | Drak'Tharon Keep | 658 | Pit of Saron |
| 601 | Azjol-Nerub | 668 | Halls of Reflection |

| Mode | Equipment item level | Health ladder | Damage ladder |
|---|---:|---:|---:|
| Normal | 60 | 1.00× | 1.00× |
| Heroic | 62 | 1.44× | 1.50× |
| Mythic | 64 | 1.88× | 2.00× |

## Combat

The 1,620 fixed budgets cover 540 map/template pairs: 458 level-60 trash and add templates and 82 level-63 bosses.
The TBC dungeons are the benchmark. Their live Normal medians are 42,664 trash health with a 4.0 damage modifier, and
345,802 boss health with a 6.0 modifier. Wrath health is `basehp1 × HealthModifier × 4 × calibration`, because
`basehp2` is 1 at levels 60 and 63. Melee is the native damage modifier times the mode factor times a calibration.
One constant per role puts the Wrath Normal medians on the TBC medians:

| Level | Health calibration | Melee calibration |
|---:|---:|---:|
| 60 | 0.4284 | 0.5333 |
| 63 | 0.6257 | 0.8000 |

Native Wrath spells hit about 2.5 times harder than native TBC spells at the same quartiles (median 2,500 against
1,000), so every Wrath spell multiplier is the mode factor times 0.4. Heroic spell ranks keep their native
SpellDifficulty offset.

Grauf (Skadi's drake, 1.38M Normal health) and Rimefang (3.32M) keep high totals: harpoons deal a share of maximum
health, and Rimefang cannot be attacked. Oculus drakes and Trial of the Champion jousting use vehicles whose own
spells are not rescaled; play-test both.

## Access

Normal and Heroic entry need level 60 at most and no average item level. Heroic Pit of Saron and Halls of Reflection
no longer ask for the previous wing's quest at level 80. Mythic has its own level-60 access rows (200-215) and uses
the Heroic spawn layout. The 48 Dungeon Finder entries and the three random Wrath queues admit levels 60 to 70.

## Loot and quests

The migrations give 1,023 equipment sources 1,846 fixed variants (10400000 onwards). Creature and chest loot routes
each rolled item to its map's variant (3,445 routes); scripted chests in the Oculus, the Culling of Stratholme,
Halls of Stone, Trial of the Champion and Halls of Reflection route like ordinary chests. 784 items unique to these
dungeons also receive owned budgets, so existing copies match. Random properties (869 mappings under zone 4395) and
80 numeric item effects (spells 8810000 onwards) follow the item budgets. Sixty-nine dungeon quests admit level-60
characters; their 112 equipment rewards use the Normal budget.

Trash and world loot follow the TBC rule as well (`rev_20261208_30` to `_34`): every equipment item a creature in
these dungeons can roll, through the CoA world-loot and trash-rare references included, routes to a variant at item
level 60, 62 or 64 by difficulty with required level 60 and its original quality. That adds 2,521 variants, 12,616
routes, random properties for 747 items and 79 effect copies (spells 8850000 onwards); 43 more items unique to these
dungeons are rescaled in place for their native difficulty. Boss loot and its Mythic quality are unchanged.

Only Heroic items show the client's Heroic tooltip (`rev_20261208_35`): Normal and Mythic variants, the originals
rescaled in place for Normal, and the Wrath keystone-rank gear drop the flag, while Heroic variants keep it.

Mythic equipment matches the TBC Mythic gear: per-slot stat medians differ by at most about 15% and weapon damage per
second is equal for every weapon type except one-handed maces.

## Keystones

Mythic runs of these dungeons join the keystone rotation with `MythicPlus.MaxExpansion = 2`. Trial of the
Champion is the exception: the client's `MythicKeystones.dbc` has no keystone for it, so no key points at it. Wrath and TBC share the
level-60 tier: the same Mythical Caches (TBC) for key levels 1-12, Mythic Coin (TBC), and TBC affixes and champions.

357 Mythic items get keystone ranks 1-40 on the TBC item-level ladder (65 at rank 1, 72 at rank 10, 95 at rank 40):
14,280 items from 10601000 with 960 effect copies (spells 8830000 onwards). `coa_mythic_tbc_item` holds them
alongside the TBC chains, and its first twelve ranks fill the shared caches.

Encounters that end without a boss kill credit their wing through their credit spell: the Tribunal of Ages, the
escape from Arthas and the three Trial of the Champion fights. Trial of the Champion has no client encounter list,
so its encounters come from `instance_encounters`. In the Violet Hold, the two opened prison bosses fill the two
prisoner encounters (`coa_mythic_wing_pool`). A wing never asks for more encounters than it has bosses, and the four
wings without enemy forces complete on their bosses alone.

## Manastorm

Wrath keystone rank N joins the Manastorm ranked cache that holds TBC rank N: 3,570 items in each of pools
9003801-9003804 (see the module's `docs/RANKED_DUNGEON_CACHE_MAPPING.md`).
