# Vaelastrasz the Corrupt (Blackwing Lair, 2026-11-29)

Creature 13020, encounter 1 (`DATA_VAELASTRAZ_THE_CORRUPT`). Output:
`modules/mod-coa-pet-battles/data/sql/db-world/rev_20261129_13_coa_pet_boss_vaelastrasz_the_corrupt.sql`;
balance fixture `modules/mod-coa-pet-battles/tests/fixtures/boss_vaelastrasz_the_corrupt.txt`.
Peers: the eight Blackwing Lair bosses by
`coa_boss_flex` health (no `coa_boss` rows on map 469; owner, 2026-11-29). Stat rule and pilot:
[lucifron.md](lucifron.md).

## Facts (isolated test server `acore_world`, every pending update applied)

| Input | Value |
|---|---|
| Creature type | 2 Dragonkin → family Dragonkin (1) |
| Script | `boss_vaelastrasz_coa` (no `coa_boss` row): spells from the script's events; facts passed with `--facts` |
| Stats (power, speed, stamina) | 389, 308, 265; health taken at 30% of `coa_boss_flex` (599,302 of 1,997,673) because the script starts him there (owner, 2026-11-29) |

## Live spells

| idx | Spell | Followed | Timing (first / period) |
|---|---|---|---|
| 0 | Fierce Blow 975011 | — | 6 s / 8.5 s |
| 1 | Draconic Cleave 2110601 | 2110602 | 8 s / 8 s |
| 2 | Scorching Breath 2110606 | — | 12 s / 12 s |
| 3 | Rage Eruption 2110617 | — | 15 s / 15 s |
| 4 | Tail Sweep 2110604 | — | 20 s / 20 s |
| 5 | Burning Adrenaline 2110621 | — | 20 s / 20 s |
| 6 | Concentrating 2110642 | — | 30 s / 60 s |

## Picks

| Slot / option | Boss spell | Numbers from | Why |
|---|---|---|---|
| 0 / 1 | Draconic Cleave | 2346 Swipe (Beast) | cone weapon cleave: active plus backline |
| 1 / 1 | Scorching Breath | 501 Flame Breath (Dragonkin) | fire breath plus the Scorched burn |
| 2 / 1 | Rage Eruption | 2539 Fel Nova (Elemental) | fire to every nearby enemy: every enemy pet |
| 0 / 2 | Fierce Blow | 349 Smash (Beast) | plain melee hit |
| 1 / 2 | Tail Sweep | 122 Tail Sweep (Dragonkin) | the dragon tail strike (Dragonkin Tail Sweep) |
| 2 / 2 | Concentrating | 225 Staggered Steps (Humanoid) | damage taken reduced while he fights the corruption |

The boss always fights with the option-1 abilities (Draconic Cleave, Scorching Breath, Rage Eruption).

## Ids

Kit 5100110; abilities 5100111–5100116; stand-in 9813020 (template copied from 13020).

## Balance (multipliers 1, `CoAPetBattlesBossBalance`, 200 seeded battles each)

| Opponent | Player wins | Boss wins | Average rounds |
|---|---|---|---|
| Random level-25 rare teams of three | 177 | 23 | 9.4 |
| Single random level-25 rare pets | 3 | 197 | 3.5 |

Reported to the owner, not tuned.

## Open points

- Burning Adrenaline (a damage-up buff on an enemy that burns it) has no pet equivalent. Not picked.
- Corruption orbs and the talk-to-start intro have no pet equivalent.
