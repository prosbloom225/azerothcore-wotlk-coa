# Flamegor (Blackwing Lair, 2026-11-29)

Creature 11981, encounter 5 (`DATA_FLAMEGOR`). Output:
`modules/mod-coa-pet-battles/data/sql/db-world/rev_20261129_17_coa_pet_boss_flamegor.sql`; balance fixture
`modules/mod-coa-pet-battles/tests/fixtures/boss_flamegor.txt`. Peers: the eight Blackwing Lair bosses by
`coa_boss_flex` health (no `coa_boss` rows on map 469; owner, 2026-11-29). Stat rule and pilot:
[lucifron.md](lucifron.md).

## Facts (isolated test server `acore_world`, every pending update applied)

| Input | Value |
|---|---|
| Creature type | 2 Dragonkin → family Dragonkin (1) |
| Script | `boss_flamegor_coa` (`boss_bwl_drakes_coa.cpp`, no `coa_boss` row): spells from the script's events; facts passed with `--facts` |
| Stats (power, speed, stamina) | 244, 271, 164 |

## Live spells

| idx | Spell | Followed | Timing (first / period) |
|---|---|---|---|
| 0 | Fierce Blow 975011 | — | 6 s / 8.5 s |
| 1 | Draconic Cleave 2110802 | 2110803 | 8 s / 8 s |
| 2 | Scorching Breath 2110807 | — | 15 s / 15 s |
| 3 | Tail Sweep 2110805 | — | 20 s / 20 s |
| 4 | Combustion 2110857 | 2110858 | 25 s / 25 s |
| 5 | Reckless Assault 2110856 | — | 30 s / 30 s |
| 6 | Hot Temper 2110855 | — | 0 s / 0 s |

## Picks

| Slot / option | Boss spell | Numbers from | Why |
|---|---|---|---|
| 0 / 1 | Draconic Cleave | 2346 Swipe (Beast) | cone weapon cleave: active plus backline |
| 1 / 1 | Scorching Breath | 501 Flame Breath (Dragonkin) | fire breath plus burn |
| 2 / 1 | Combustion | 647 Bombing Run (Mechanical) | living bomb that explodes later: hit now, explosion after a delay |
| 0 / 2 | Fierce Blow | 349 Smash (Beast) | plain melee hit |
| 1 / 2 | Tail Sweep | 122 Tail Sweep (Dragonkin) | the dragon tail strike |
| 2 / 2 | Reckless Assault | 1392 Enrage (Beast) | faster attacks while taking more damage: damage dealt and taken up |

The boss always fights with the option-1 abilities (Draconic Cleave, Scorching Breath, Combustion). Tooltip flavour
words replaced (`tooltip_replace`, numbers untouched): Combustion.

## Ids

Kit 5100150; abilities 5100151–5100156; stand-in 9811981 (template copied from 11981).

## Balance (multipliers 1, `CoAPetBattlesBossBalance`, 200 seeded battles each)

| Opponent | Player wins | Boss wins | Average rounds |
|---|---|---|---|
| Random level-25 rare teams of three | 198 | 2 | 8.0 |
| Single random level-25 rare pets | 37 | 163 | 4.5 |

Reported to the owner, not tuned.

## Open points

- Hot Temper (taunt immunity) and Stress have no pet equivalent.
