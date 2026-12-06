# Nefarian (Blackwing Lair, 2026-11-29)

Creature 11583, encounter 7 (`DATA_NEFARIAN`). Output:
`modules/mod-coa-pet-battles/data/sql/db-world/rev_20261129_19_coa_pet_boss_nefarian.sql`; balance fixture
`modules/mod-coa-pet-battles/tests/fixtures/boss_nefarian.txt`. Peers: the eight Blackwing Lair bosses by
`coa_boss_flex` health (no `coa_boss` rows on map 469; owner, 2026-11-29). Stat rule and pilot:
[lucifron.md](lucifron.md).

## Facts (isolated test server `acore_world`, every pending update applied)

| Input | Value |
|---|---|
| Creature type | 2 Dragonkin → family Dragonkin (1) |
| Script | `boss_nefarian_coa` (no `coa_boss` row, summoned by Lord Victor Nefarius): spells from the script's events in his own phase; `draft --map 469`; his home position follows his flight path to its last node, on the lair floor |
| Stats (power, speed, stamina) | 623, 494, 883 |

## Live spells

| idx | Spell | Followed | Timing (first / period) |
|---|---|---|---|
| 0 | Fierce Blow 975011 | — | 6 s / 8.5 s |
| 1 | Draconic Cleave 2111265 | 2111266 | 8 s / 8 s |
| 2 | Shadow Flame Breath 2111252 | — | 12 s / 20 s |
| 3 | Tail Sweep 2111268 | — | 20 s / 20 s |
| 4 | Bellowing Roar 2111273 | 22686 | 30 s / 30 s |
| 5 | Berserk 2100213 | — | 600 s / 0 s |

## Picks

| Slot / option | Boss spell | Numbers from | Why |
|---|---|---|---|
| 0 / 1 | Shadow Flame Breath | 393 Shadowflame (Dragonkin) | shadowflame breath: the Dragonkin Shadowflame breath |
| 1 / 1 | Bellowing Roar | 362 Howl (Beast) | fear roar: the next attack against the target deals 100% more |
| 2 / 1 | Shadow Flame | 178 Immolate (Elemental) | stacking shadowflame damage over time: hit plus burn |
| 0 / 2 | Draconic Cleave | 2346 Swipe (Beast) | cone weapon cleave: active plus backline |
| 1 / 2 | Tail Sweep | 122 Tail Sweep (Dragonkin) | the dragon tail strike |
| 2 / 2 | Fierce Blow | 349 Smash (Beast) | plain melee hit |

The boss always fights with the option-1 abilities (Shadow Flame Breath, Bellowing Roar, Shadow Flame). Tooltip flavour
words replaced (`tooltip_replace`, numbers untouched): Bellowing Roar.

## Ids

Kit 5100170; abilities 5100171–5100176; stand-in 9811583 (template copied from 11583).

## Balance (multipliers 1, `CoAPetBattlesBossBalance`, 200 seeded battles each)

| Opponent | Player wins | Boss wins | Average rounds |
|---|---|---|---|
| Random level-25 rare teams of three | 137 | 63 | 13.0 |
| Single random level-25 rare pets | 1 | 199 | 4.4 |

Reported to the owner, not tuned.

## Open points

- Lord Victor Nefarius' phase (adds, Shadow Bolt, Shadow Prison) is not part of the pet.
- Class calls, the Shadow Flame Legion and Veil of Shadow have no pet equivalent.
- The scenario summons Nefarian at the GM; in the raid his pet appears at the last node of his flight path (-7502,
  -1256, 476.8).
