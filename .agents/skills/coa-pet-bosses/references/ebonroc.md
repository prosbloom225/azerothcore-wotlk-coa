# Ebonroc (Blackwing Lair, 2026-11-29)

Creature 14601, encounter 4 (`DATA_EBONROC`). Output:
`modules/mod-coa-pet-battles/data/sql/db-world/rev_20261129_16_coa_pet_boss_ebonroc.sql`; balance fixture
`modules/mod-coa-pet-battles/tests/fixtures/boss_ebonroc.txt`. Peers: the eight Blackwing Lair bosses by `coa_boss_flex`
health (no `coa_boss` rows on map 469; owner, 2026-11-29). Stat rule and pilot: [lucifron.md](lucifron.md).

## Facts (isolated test server `acore_world`, every pending update applied)

| Input | Value |
|---|---|
| Creature type | 2 Dragonkin → family Dragonkin (1) |
| Script | `boss_ebonroc_coa` (`boss_bwl_drakes_coa.cpp`, no `coa_boss` row): spells from the script's events; facts passed with `--facts` |
| Stats (power, speed, stamina) | 244, 271, 164 |

## Live spells

| idx | Spell | Followed | Timing (first / period) |
|---|---|---|---|
| 0 | Fierce Blow 975011 | — | 6 s / 8.5 s |
| 1 | Draconic Cleave 2110802 | 2110803 | 8 s / 8 s |
| 2 | Dark Breath 2110830 | — | 15 s / 15 s |
| 3 | Tail Sweep 2110805 | — | 20 s / 20 s |
| 4 | Shadow of Ebonroc 2110837 | 2110841 | 30 s / 30 s |

## Picks

| Slot / option | Boss spell | Numbers from | Why |
|---|---|---|---|
| 0 / 1 | Draconic Cleave | 2346 Swipe (Beast) | cone weapon cleave: active plus backline |
| 1 / 1 | Dark Breath | 393 Shadowflame (Dragonkin) | shadow breath: the Dragonkin Shadowflame breath |
| 2 / 1 | Shadow of Ebonroc | 449 Absorb (Undead) | his hits on the marked target heal him: hit that heals the user |
| 0 / 2 | Fierce Blow | 349 Smash (Beast) | plain melee hit |
| 1 / 2 | Tail Sweep | 122 Tail Sweep (Dragonkin) | the dragon tail strike |

The boss always fights with the option-1 abilities (Draconic Cleave, Dark Breath, Shadow of Ebonroc).

## Ids

Kit 5100140; abilities 5100141–5100145; stand-in 9814601 (template copied from 14601).

## Balance (multipliers 1, `CoAPetBattlesBossBalance`, 200 seeded battles each)

| Opponent | Player wins | Boss wins | Average rounds |
|---|---|---|---|
| Random level-25 rare teams of three | 184 | 16 | 10.2 |
| Single random level-25 rare pets | 16 | 184 | 4.9 |

Reported to the owner, not tuned.

## Open points

- Stress has no pet equivalent.
