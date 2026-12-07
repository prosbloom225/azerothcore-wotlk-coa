# Razorgore the Untamed (Blackwing Lair, 2026-11-29)

Creature 12435, encounter 0 (`DATA_RAZORGORE_THE_UNTAMED`). Output:
`modules/mod-coa-pet-battles/data/sql/db-world/rev_20261129_12_coa_pet_boss_razorgore_the_untamed.sql`; balance fixture
`modules/mod-coa-pet-battles/tests/fixtures/boss_razorgore_the_untamed.txt`. Peers: the eight Blackwing Lair bosses by
`coa_boss_flex` health (no `coa_boss` rows on map 469; owner, 2026-11-29). Stat rule and pilot:
[lucifron.md](lucifron.md).

## Facts (isolated test server `acore_world`, every pending update applied)

| Input | Value |
|---|---|
| Creature type | 2 Dragonkin → family Dragonkin (1) |
| Script | `boss_razorgore_coa` (`mod-coa-raid-difficulty`, no `coa_boss` row): spells from the script's events; facts passed with `--facts` |
| Stats (power, speed, stamina) | 261, 329, 246 |

## Live spells

| idx | Spell | Followed | Timing (first / period) |
|---|---|---|---|
| 0 | Mortal Cleave 2110417 | 2110418 | 5 s / 8 s |
| 1 | Fierce Blow 975011 | — | 6 s / 8.5 s |
| 2 | Fireball Storm 2110401 | 2110402 | 8 s / 15 s |
| 3 | War Stomp 2110406 | 2110407 | 12 s / 20 s |
| 4 | Conflagration 2110411 | 2110412 | 15 s / 30 s |
| 5 | Untamed Fury 2110420 | — | 0 s / 0 s |

## Picks

| Slot / option | Boss spell | Numbers from | Why |
|---|---|---|---|
| 0 / 1 | Mortal Cleave | 792 Darkflame (Elemental) | weapon cleave that leaves the target healing less: hit plus healing received reduced |
| 1 / 1 | Fireball Storm | 503 Flamethrower (Elemental) | fire area hit that keeps burning: hit plus burn |
| 2 / 1 | War Stomp | 814 Rupture (Elemental) | stomp that knocks everyone down: hit with a chance to stun |
| 0 / 2 | Fierce Blow | 349 Smash (Beast) | plain melee hit |
| 1 / 2 | Conflagration | 178 Immolate (Elemental) | sets the target aflame (and in panic): hit plus burn |
| 2 / 2 | Untamed Fury | 1965 Frenzy (Elemental) | stacking rage once the eggs are gone: hit plus damage dealt up |

The boss always fights with the option-1 abilities (Mortal Cleave, Fireball Storm, War Stomp).

## Ids

Kit 5100100; abilities 5100101–5100106; stand-in 9812435 (template copied from 12435).

## Balance (multipliers 1, `CoAPetBattlesBossBalance`, 200 seeded battles each)

| Opponent | Player wins | Boss wins | Average rounds |
|---|---|---|---|
| Random level-25 rare teams of three | 183 | 17 | 9.4 |
| Single random level-25 rare pets | 7 | 193 | 3.7 |

Reported to the owner, not tuned.

## Open points

- Phase one (mind-controlling Razorgore to destroy the eggs) has no pet equivalent; the pet is phase two.
- Conflagration's fear is not kept; only its burn.
