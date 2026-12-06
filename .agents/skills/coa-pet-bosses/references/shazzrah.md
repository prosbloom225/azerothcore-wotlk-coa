# Shazzrah (Molten Core, 2026-11-29)

Creature 12264, encounter 4 (`DATA_SHAZZRAH`). Output:
`modules/mod-coa-pet-battles/data/sql/db-world/rev_20261129_06_coa_pet_boss_shazzrah.sql`; balance fixture
`modules/mod-coa-pet-battles/tests/fixtures/boss_shazzrah.txt`. Peers, stat rule and the Lucifron pilot:
[lucifron.md](lucifron.md).

## Facts (isolated test server `acore_world`, every pending update applied)

| Input | Value |
|---|---|
| Creature type | 7 Humanoid → family Humanoid (0) |
| Script | `coa_boss_ai` (live kit `coa_boss_schedule`) |
| Stats (power, speed, stamina) | 466, 483, 453 |

## Live spells

| idx | Spell | Followed | Timing (first / period) |
|---|---|---|---|
| 0 | Arcane Explosion 2105601 | — | 3.6 s / 8.4 s |
| 1 | Fierce Blow 975011 | — | 6.6 s / 9.2 s |
| 2 | Dampen Magic 2105607 | 2105608 | 14.1 s / 30.2 s |
| 3 | Blink 2105611 | — | 14.6 s / 16.4 s |
| 4 | Arcane Instability 2105605 | 2105606 | 18.4 s / 65.2 s |
| 5 | Mass Counterspell 2105609 | 2105610 | 23.6 s / 34.8 s |
| 6 | Arcane Force Nova 2105612 | 2105617 | 44.3 s / 64.599 s |

## Picks

| Slot / option | Boss spell | Numbers from | Why |
|---|---|---|---|
| 0 / 1 | Arcane Explosion | 299 Arcane Explosion (Magic) | same-named arcane hit on the active pet with splash to the backline |
| 1 / 1 | Arcane Instability | 362 Howl (Beast) | magic damage taken +100%: the next attack against the target deals 100% more |
| 2 / 1 | Mass Counterspell | 308 Counterspell (Magic) | interrupt: hit that interrupts the opponent's round |
| 0 / 2 | Fierce Blow | 349 Smash (Beast) | plain melee hit |
| 1 / 2 | Blink | 616 Blinkstrike (Magic) | teleport strike that always goes first |
| 2 / 2 | Dampen Magic | 225 Staggered Steps (Humanoid) | self buff, magic damage taken −51%: all damage taken −50% for 2 rounds |

The boss always fights with the option-1 abilities (Arcane Explosion, Arcane Instability, Mass Counterspell). Tooltip
flavour words replaced (`tooltip_replace`, numbers untouched): Arcane Instability.

## Ids

Kit 5100040; abilities 5100041–5100046; stand-in 9812264 (template copied from 12264).

## Balance (multipliers 1, `CoAPetBattlesBossBalance`, 200 seeded battles each)

| Opponent | Player wins | Boss wins | Average rounds |
|---|---|---|---|
| Random level-25 rare teams of three | 15 | 185 | 17.0 |
| Single random level-25 rare pets | 1 | 199 | 5.1 |

Reported to the owner, not tuned.

## Open points

- Arcane Force Nova 2105612 (7th live spell) is not picked: six slots, and Arcane Explosion already covers the arcane
  area hit.
- Blink and Mass Counterspell are `unknown` in the draft; their kinds were decided from the tooltips.
