# Firemaw (Blackwing Lair, 2026-11-29)

Creature 11983, encounter 3 (`DATA_FIREMAW`). Output:
`modules/mod-coa-pet-battles/data/sql/db-world/rev_20261129_15_coa_pet_boss_firemaw.sql`; balance fixture
`modules/mod-coa-pet-battles/tests/fixtures/boss_firemaw.txt`. Peers: the eight Blackwing Lair bosses by `coa_boss_flex`
health (no `coa_boss` rows on map 469; owner, 2026-11-29). Stat rule and pilot: [lucifron.md](lucifron.md).

## Facts (isolated test server `acore_world`, every pending update applied)

| Input | Value |
|---|---|
| Creature type | 2 Dragonkin → family Dragonkin (1) |
| Script | `boss_firemaw_coa` (`boss_bwl_drakes_coa.cpp`, no `coa_boss` row): spells from the script's events; facts passed with `--facts` |
| Stats (power, speed, stamina) | 244, 271, 164 |

## Live spells

| idx | Spell | Followed | Timing (first / period) |
|---|---|---|---|
| 0 | Fierce Blow 975011 | — | 6 s / 8.5 s |
| 1 | Draconic Cleave 2110802 | 2110803 | 8 s / 8 s |
| 2 | Scorching Breath 2110807 | — | 15 s / 15 s |
| 3 | Tail Sweep 2110805 | — | 20 s / 20 s |
| 4 | Flame Buffet 2110818 | 2110823 | 10 s / 10 s |

## Picks

| Slot / option | Boss spell | Numbers from | Why |
|---|---|---|---|
| 0 / 1 | Draconic Cleave | 2346 Swipe (Beast) | cone weapon cleave: active plus backline |
| 1 / 1 | Scorching Breath | 501 Flame Breath (Dragonkin) | fire breath plus burn |
| 2 / 1 | Flame Buffet | 515 Flyby (Flying) | stacking fire damage taken: hit plus damage taken up |
| 0 / 2 | Fierce Blow | 349 Smash (Beast) | plain melee hit |
| 1 / 2 | Tail Sweep | 122 Tail Sweep (Dragonkin) | the dragon tail strike |

The boss always fights with the option-1 abilities (Draconic Cleave, Scorching Breath, Flame Buffet).

## Ids

Kit 5100130; abilities 5100131–5100135; stand-in 9811983 (template copied from 11983).

## Balance (multipliers 1, `CoAPetBattlesBossBalance`, 200 seeded battles each)

| Opponent | Player wins | Boss wins | Average rounds |
|---|---|---|---|
| Random level-25 rare teams of three | 199 | 1 | 7.8 |
| Single random level-25 rare pets | 31 | 169 | 4.5 |

Reported to the owner, not tuned.

## Open points

- Stress (stacks when another drake dies) and Coward have no pet equivalent.
