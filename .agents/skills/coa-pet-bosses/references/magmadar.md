# Magmadar (Molten Core, 2026-11-29)

Creature 11982, encounter 1 (`DATA_MAGMADAR`). Output:
`modules/mod-coa-pet-battles/data/sql/db-world/rev_20261129_03_coa_pet_boss_magmadar.sql`; balance fixture
`modules/mod-coa-pet-battles/tests/fixtures/boss_magmadar.txt`. Peers, stat rule and the Lucifron pilot:
[lucifron.md](lucifron.md).

## Facts (isolated test server `acore_world`, every pending update applied)

| Input | Value |
|---|---|
| Creature type | 1 Beast → family Beast (7) |
| Script | stock `boss_magmadar` (no `coa_boss` row, no `coa_boss_schedule`): spells from the script's events and the `creature_template_addon` aura; facts passed with `--facts`, encounter set to `DATA_MAGMADAR` |
| Stats (power, speed, stamina) | 610, 595, 795 |

## Live spells

| idx | Spell | Followed | Timing (first / period) |
|---|---|---|---|
| 0 | Magma Spit 19449 | — | 0 s / 0 s |
| 1 | Enrage 19451 | — | 8.5 s / 15 s |
| 2 | Panic 19408 | — | 9.5 s / 31 s |
| 3 | Lava Bomb 19411 | 19428 | 12 s / 12 s |

## Picks

| Slot / option | Boss spell | Numbers from | Why |
|---|---|---|---|
| 0 / 1 | Magma Spit | 178 Immolate (Elemental) | his melee procs a fire hit plus a stacking burn (19450): hit plus burn |
| 1 / 1 | Panic | 362 Howl (Beast) | area fear; the closest fear shape makes the target take more damage from the next attack |
| 2 / 1 | Enrage | 1392 Enrage (Beast) | self haste buff; damage dealt up (and taken up) is the closest self buff |
| 0 / 2 | Lava Bomb | 503 Flamethrower (Elemental) | fire puddle that burns over time: hit plus a short burn |

The boss always fights with the option-1 abilities (Magma Spit, Panic, Enrage). Tooltip flavour words replaced
(`tooltip_replace`, numbers untouched): Panic.

## Ids

Kit 5100010; abilities 5100011–5100014; stand-in 9811982 (template copied from 11982).

## Balance (multipliers 1, `CoAPetBattlesBossBalance`, 200 seeded battles each)

| Opponent | Player wins | Boss wins | Average rounds |
|---|---|---|---|
| Random level-25 rare teams of three | 200 | 0 | 10.8 |
| Single random level-25 rare pets | 48 | 152 | 7.0 |

Reported to the owner, not tuned.

## Open points

- Lava Bomb (ranged) 20474 shares Lava Bomb's effect and is not a separate pick.
- Magmadar has no `coa_boss` row, so he is not one of the stat peers; his health equals the strongest peer (Garr), so he
  gets the full budget.
