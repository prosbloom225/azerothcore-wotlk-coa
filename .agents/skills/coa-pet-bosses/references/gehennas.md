# Gehennas (Molten Core, 2026-11-29)

Creature 12259, encounter 2 (`DATA_GEHENNAS`). Output:
`modules/mod-coa-pet-battles/data/sql/db-world/rev_20261129_04_coa_pet_boss_gehennas.sql`; balance fixture
`modules/mod-coa-pet-battles/tests/fixtures/boss_gehennas.txt`. Peers, stat rule and the Lucifron pilot:
[lucifron.md](lucifron.md).

## Facts (isolated test server `acore_world`, every pending update applied)

| Input | Value |
|---|---|
| Creature type | 7 Humanoid → family Humanoid (0) |
| Script | `coa_boss_ai` (live kit `coa_boss_schedule`) |
| Stats (power, speed, stamina) | 509, 527, 564 |

## Live spells

| idx | Spell | Followed | Timing (first / period) |
|---|---|---|---|
| 0 | Fierce Blow 975011 | — | 7 s / 8.5 s |
| 1 | Rain of Fire 2105407 | — | 8.5 s / 30 s |
| 2 | Incinerate 2105405 | 2105406 | 9.5 s / 15.1 s |
| 3 | Curse of Gehennas 2105415 | 2105416 | 11.1 s / 39.9 s |
| 4 | Immolate 2105429 | 2105430 | 15.4 s / 20 s |
| 5 | Conjure Flame Orb 2105417 | — | 50.7 s / 78.1 s |

## Picks

| Slot / option | Boss spell | Numbers from | Why |
|---|---|---|---|
| 0 / 1 | Incinerate | 113 Burn (Elemental) | single-target fire hit, no cooldown |
| 1 / 1 | Rain of Fire | 503 Flamethrower (Elemental) | fire area that keeps burning: hit plus a burn |
| 2 / 1 | Curse of Gehennas | 792 Darkflame (Elemental) | healing taken reduced, the curse's whole effect |
| 0 / 2 | Fierce Blow | 349 Smash (Beast) | plain melee hit, the weapon-damage analogue (as Lucifron) |
| 1 / 2 | Immolate | 178 Immolate (Elemental) | fire hit plus damage over time |
| 2 / 2 | Conjure Flame Orb | 319 Magma Wave (Elemental) | travelling orb that sears everyone in its path: damage to every enemy pet |

The boss always fights with the option-1 abilities (Incinerate, Rain of Fire, Curse of Gehennas).

## Ids

Kit 5100020; abilities 5100021–5100026; stand-in 9812259 (template copied from 12259).

## Balance (multipliers 1, `CoAPetBattlesBossBalance`, 200 seeded battles each)

| Opponent | Player wins | Boss wins | Average rounds |
|---|---|---|---|
| Random level-25 rare teams of three | 31 | 169 | 13.0 |
| Single random level-25 rare pets | 0 | 200 | 3.7 |

Reported to the owner, not tuned.

## Open points

- Conjure Flame Orb is `unknown` in the draft (dummy plus trigger); its kind was decided from the tooltip.
- Curse of Gehennas' mana burn on dispel has no pet-battle equivalent.
