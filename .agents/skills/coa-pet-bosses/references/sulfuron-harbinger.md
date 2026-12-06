# Sulfuron Harbinger (Molten Core, 2026-11-29)

Creature 12098, encounter 6 (`DATA_SULFURON`). Output:
`modules/mod-coa-pet-battles/data/sql/db-world/rev_20261129_08_coa_pet_boss_sulfuron_harbinger.sql`; balance fixture
`modules/mod-coa-pet-battles/tests/fixtures/boss_sulfuron_harbinger.txt`. Peers, stat rule and the Lucifron pilot:
[lucifron.md](lucifron.md).

## Facts (isolated test server `acore_world`, every pending update applied)

| Input | Value |
|---|---|
| Creature type | 7 Humanoid → family Humanoid (0) |
| Script | `coa_boss_ai` (live kit `coa_boss_schedule`) |
| Stats (power, speed, stamina) | 308, 319, 171 |

## Live spells

| idx | Spell | Followed | Timing (first / period) |
|---|---|---|---|
| 0 | Flame Spear 19781 | — | 1.4 s / 12.7 s |
| 1 | Hand of Ragnaros 19780 | — | 4.5 s / 13 s |
| 2 | Dark Strike 19777 | — | 6.6 s / 8.2 s |
| 3 | Inspire 19779 | — | 11.5 s / 22.8 s |
| 4 | Demoralizing Shout 19778 | — | 11.9 s / 15.1 s |
| 5 | Fierce Blow 975011 | — | 18.8 s / 8.4 s |
| 6 | Conflagrate 2105905 | 2105906 | 0 s / 0 s at 50% health |

## Picks

| Slot / option | Boss spell | Numbers from | Why |
|---|---|---|---|
| 0 / 1 | Dark Strike | 210 Shadow Slash (Undead) | melee hit as shadow damage |
| 1 / 1 | Hand of Ragnaros | 769 Surge of Light (Humanoid) | fire hit with knockback and stun: hit with a chance to stun |
| 2 / 1 | Inspire | 347 Roar (Beast) | allies deal more damage and attack faster; alone, the boss buffs itself: hit plus damage dealt up |
| 0 / 2 | Flame Spear | 1738 Chaos Nova (Elemental) | fire hit that scorches nearby enemies: active plus backline |
| 1 / 2 | Demoralizing Shout | 486 Drain Power (Magic) | enemy damage dealt reduced |
| 2 / 2 | Conflagrate | 178 Immolate (Elemental) | fire damage over time (at 50% health) |

The boss always fights with the option-1 abilities (Dark Strike, Hand of Ragnaros, Inspire).

## Ids

Kit 5100060; abilities 5100061–5100066; stand-in 9812098 (template copied from 12098).

## Balance (multipliers 1, `CoAPetBattlesBossBalance`, 200 seeded battles each)

| Opponent | Player wins | Boss wins | Average rounds |
|---|---|---|---|
| Random level-25 rare teams of three | 131 | 69 | 11.6 |
| Single random level-25 rare pets | 10 | 190 | 4.2 |

Reported to the owner, not tuned.

## Open points

- Fierce Blow (7th live spell) is not picked.
- Sulfuron's health is the lowest of the peers, so his stat total is the smallest (798).
