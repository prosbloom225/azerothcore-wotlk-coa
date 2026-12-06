# Ragnaros (Molten Core, 2026-11-29)

Creature 11502, encounter 9 (`DATA_RAGNAROS`). Output:
`modules/mod-coa-pet-battles/data/sql/db-world/rev_20261129_11_coa_pet_boss_ragnaros.sql`; balance fixture
`modules/mod-coa-pet-battles/tests/fixtures/boss_ragnaros.txt`. Peers, stat rule and the Lucifron pilot:
[lucifron.md](lucifron.md).

## Facts (isolated test server `acore_world`, every pending update applied)

| Input | Value |
|---|---|
| Creature type | 4 Elemental → family Elemental (6) |
| Script | stock `boss_ragnaros` with Ascension spells (no `coa_boss` row): spells from the script's events; summoned, so `draft --map 409`; encounter set to `DATA_RAGNAROS` |
| Stats (power, speed, stamina) | 357, 325, 1318; health 2,394,118 is above every peer, budget capped at 2000 by the owner's decision (2026-11-29) |

## Live spells

| idx | Spell | Followed | Timing (first / period) |
|---|---|---|---|
| 0 | Wrath of Ragnaros 2108623 | — | 0 s / 25 s |
| 1 | Hand of Ragnaros 2108612 | — | 0 s / 20 s |
| 2 | Magma Blast 2108607 | 2108608 | 4 s / 4 s |
| 3 | Super Nova 2108627 | — | 0 s / 12 s |
| 4 | Lava Burst Randomizer 21908 | — | 10 s / 0 s |

## Picks

| Slot / option | Boss spell | Numbers from | Why |
|---|---|---|---|
| 0 / 1 | Magma Blast | 515 Flyby (Flying) | ranged lava hit that raises fire damage taken: hit plus damage taken up |
| 1 / 1 | Wrath of Ragnaros | 1764 Cosmic Smash (Elemental) | area fire hit with knock-up: active plus backline |
| 2 / 1 | Hand of Ragnaros | 178 Immolate (Elemental) | stacking fire damage over time: hit plus burn |
| 0 / 2 | Super Nova | 2539 Fel Nova (Elemental) | fire damage to every enemy regardless of distance: every enemy pet |
| 1 / 2 | Lava Burst | 418 Geyser (Elemental) | eruptions under the raid: delayed eruption under the enemy team |

The boss always fights with the option-1 abilities (Magma Blast, Wrath of Ragnaros, Hand of Ragnaros). Tooltip flavour
words replaced (`tooltip_replace`, numbers untouched): Lava Burst.

## Ids

Kit 5100090; abilities 5100091–5100095; stand-in 9811502 (template copied from 11502).

## Balance (multipliers 1, `CoAPetBattlesBossBalance`, 200 seeded battles each)

| Opponent | Player wins | Boss wins | Average rounds |
|---|---|---|---|
| Random level-25 rare teams of three | 151 | 49 | 16.0 |
| Single random level-25 rare pets | 2 | 198 | 5.6 |

Reported to the owner, not tuned.

## Open points

- Ragnaros is summoned and stands in lava; check where his home position puts the pet in the gameplay run.
- Submerge and Sons of Flame have no pet equivalent.
- Lava Burst's randomizer 21908 has no icon; the icon and visual come from the Lava Burst trap 21158.
