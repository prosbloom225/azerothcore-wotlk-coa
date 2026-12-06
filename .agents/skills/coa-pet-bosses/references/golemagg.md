# Golemagg the Incinerator (Molten Core, 2026-11-29)

Creature 11988, encounter 7 (`DATA_GOLEMAGG`). Output:
`modules/mod-coa-pet-battles/data/sql/db-world/rev_20261129_09_coa_pet_boss_golemagg.sql`; balance fixture
`modules/mod-coa-pet-battles/tests/fixtures/boss_golemagg.txt`. Peers, stat rule and the Lucifron pilot:
[lucifron.md](lucifron.md).

## Facts (isolated test server `acore_world`, every pending update applied)

| Input | Value |
|---|---|
| Creature type | 5 Giant → family Elemental (6); Giant has no mapping, Elemental chosen by the owner (2026-11-29) |
| Script | `coa_boss_ai` (live kit `coa_boss_schedule`) |
| Stats (power, speed, stamina) | 681, 564, 754 |

## Live spells

| idx | Spell | Followed | Timing (first / period) |
|---|---|---|---|
| 0 | Fierce Blow 975011 | — | 6.7 s / 8.3 s |
| 1 | Lava Burst 2105812 | 2105814 | 6.9 s / 12.1 s |
| 2 | Massive Stomp 2105817 | — | 9 s / 45.1 s |
| 3 | Magma Splash 2105802 | — | 10 s / 18 s |
| 4 | Molten Armor 2105806 | — | 16 s / 32 s |
| 5 | Cave In 2105825 | — | 35 s / 55 s |

## Picks

| Slot / option | Boss spell | Numbers from | Why |
|---|---|---|---|
| 0 / 1 | Fierce Blow | 349 Smash (Beast) | plain melee hit |
| 1 / 1 | Magma Splash | 178 Immolate (Elemental) | stacking fire damage over time on the tank: hit plus burn |
| 2 / 1 | Massive Stomp | 814 Rupture (Elemental) | ground shake that stuns: hit with a chance to stun |
| 0 / 2 | Lava Burst | 503 Flamethrower (Elemental) | lava hit that keeps burning: hit plus burn |
| 1 / 2 | Cave In | 628 Rock Barrage (Elemental) | falling rocks over an area: rocks that keep hitting the current pet |
| 2 / 2 | Molten Armor | 305 Exposed Wounds (Beast) | armor reduced: every attack against the target deals more |

The boss always fights with the option-1 abilities (Fierce Blow, Magma Splash, Massive Stomp).

## Ids

Kit 5100070; abilities 5100071–5100076; stand-in 9811988 (template copied from 11988).

## Balance (multipliers 1, `CoAPetBattlesBossBalance`, 200 seeded battles each)

| Opponent | Player wins | Boss wins | Average rounds |
|---|---|---|---|
| Random level-25 rare teams of three | 79 | 121 | 12.8 |
| Single random level-25 rare pets | 0 | 200 | 3.6 |

Reported to the owner, not tuned.

## Open points

- Golemagg's Core Rager adds are not part of the pet; the boss fights alone.
