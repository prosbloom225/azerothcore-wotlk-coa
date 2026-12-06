# Baron Geddon (Molten Core, 2026-11-29)

Creature 12056, encounter 5 (`DATA_GEDDON`). Output:
`modules/mod-coa-pet-battles/data/sql/db-world/rev_20261129_07_coa_pet_boss_baron_geddon.sql`; balance fixture
`modules/mod-coa-pet-battles/tests/fixtures/boss_baron_geddon.txt`. Peers, stat rule and the Lucifron pilot:
[lucifron.md](lucifron.md).

## Facts (isolated test server `acore_world`, every pending update applied)

| Input | Value |
|---|---|
| Creature type | 4 Elemental → family Elemental (6) |
| Script | `coa_boss_ai` (live kit `coa_boss_schedule`) |
| Stats (power, speed, stamina) | 464, 549, 587 |

## Live spells

| idx | Spell | Followed | Timing (first / period) |
|---|---|---|---|
| 0 | Fire Strike 2105749 | — | 1.5 s / 3 s |
| 1 | Fierce Fire Strike 2105750 | — | 2.3 s / 7.3 s |
| 2 | Ignite Powers 2105717 | 2105718 | 9.1 s / 39.9 s |
| 3 | Engulf in Flames 2105751 | 2105752 | 11.1 s / 24.6 s |
| 4 | Living Bomb 2105701 | 2105702 | 14.2 s / 49 s |
| 5 | Melt Through 2105756 | — | 15.3 s / 27.6 s |
| 6 | Inferno 2105740 | — | 29.1 s / 60.1 s |
| 7 | Armageddon 2105747 | — | 0 s / 0 s at 4% health |

## Picks

| Slot / option | Boss spell | Numbers from | Why |
|---|---|---|---|
| 0 / 1 | Fire Strike | 113 Burn (Elemental) | basic melee hit as fire damage |
| 1 / 1 | Living Bomb | 647 Bombing Run (Mechanical) | hit now, explosion after a delay |
| 2 / 1 | Inferno | 409 Immolation (Elemental) | Geddon releases fire around himself every second: the caster burns the current enemy each round |
| 0 / 2 | Fierce Fire Strike | 179 Conflagrate (Elemental) | the stronger fire strike: a heavier hit, more against a burning target |
| 1 / 2 | Ignite Powers | 178 Immolate (Elemental) | fire damage over time (healing taken reduction dropped) |
| 2 / 2 | Engulf in Flames | 792 Darkflame (Elemental) | heal absorb on the target: healing received reduced |

The boss always fights with the option-1 abilities (Fire Strike, Living Bomb, Inferno). Tooltip flavour words replaced
(`tooltip_replace`, numbers untouched): Living Bomb.

## Ids

Kit 5100050; abilities 5100051–5100056; stand-in 9812056 (template copied from 12056).

## Balance (multipliers 1, `CoAPetBattlesBossBalance`, 200 seeded battles each)

| Opponent | Player wins | Boss wins | Average rounds |
|---|---|---|---|
| Random level-25 rare teams of three | 173 | 27 | 11.6 |
| Single random level-25 rare pets | 6 | 194 | 4.9 |

Reported to the owner, not tuned.

## Open points

- Armageddon (at 4% health, root and explode) and Melt Through are not picked; the closest library Armageddon kills the
  caster.
- Ignite Powers' healing reduction and power burn have no slot of their own.
