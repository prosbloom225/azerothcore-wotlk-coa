# Majordomo Executus (Molten Core, 2026-11-29)

Creature 12018, encounter 8 (`DATA_MAJORDOMO_EXECUTUS`). Output:
`modules/mod-coa-pet-battles/data/sql/db-world/rev_20261129_10_coa_pet_boss_majordomo_executus.sql`; balance fixture
`modules/mod-coa-pet-battles/tests/fixtures/boss_majordomo_executus.txt`. Peers, stat rule and the Lucifron pilot:
[lucifron.md](lucifron.md).

## Facts (isolated test server `acore_world`, every pending update applied)

| Input | Value |
|---|---|
| Creature type | 7 Humanoid → family Humanoid (0) |
| Script | stock `boss_majordomo` (no `coa_boss` row): spells from the script's events; summoned by the instance, so `draft --map 409` and the pet appears at his home position; encounter set to `DATA_MAJORDOMO_EXECUTUS` |
| Stats (power, speed, stamina) | 466, 551, 595 |

## Live spells

| idx | Spell | Followed | Timing (first / period) |
|---|---|---|---|
| 0 | Fierce Blow 975011 | — | 6 s / 6 s |
| 1 | Magic Reflection 20619 | — | 30 s / 30 s |
| 2 | Damage Shield 21075 | — | 30 s / 30 s |
| 3 | Teleport 20534 | — | 15 s / 30 s |
| 4 | Aegis of Ragnaros 20620 | — | 0 s / 0 s |

## Picks

| Slot / option | Boss spell | Numbers from | Why |
|---|---|---|---|
| 0 / 1 | Fierce Blow | 349 Smash (Beast) | plain melee hit (CoA addition in the script) |
| 1 / 1 | Magic Reflection | 1105 Reflective Shield (Humanoid) | reflects harmful spells: 50% of damage taken goes back to the attacker |
| 2 / 1 | Teleport | 178 Immolate (Elemental) | sends the target into burning coals: hit plus burn |
| 0 / 2 | Damage Shield | 318 Thorns (Elemental) | damage to attackers: damage each time the user is hit |
| 1 / 2 | Aegis of Ragnaros | 934 Bubble (Humanoid) | absorb shield: blocks the next two attacks |

The boss always fights with the option-1 abilities (Fierce Blow, Magic Reflection, Teleport).

## Ids

Kit 5100080; abilities 5100081–5100085; stand-in 9812018 (template copied from 12018).

## Balance (multipliers 1, `CoAPetBattlesBossBalance`, 200 seeded battles each)

| Opponent | Player wins | Boss wins | Average rounds |
|---|---|---|---|
| Random level-25 rare teams of three | 139 | 61 | 14.8 |
| Single random level-25 rare pets | 1 | 199 | 5.3 |

Reported to the owner, not tuned.

## Open points

- The encounter completes without a death (the script sets DONE when his adds die); his Reset sets NOT_STARTED first, so
  the pet spawns.
- He is summoned and alive when his encounter completes. `HomeOf` looked only for dead bosses, so his pet never spawned;
  it now falls back to a living boss (fixed with this conversion, covered by `pet-battles-boss-molten-core`).
- Sacrificial Chains (summons an add) has no pet equivalent.
