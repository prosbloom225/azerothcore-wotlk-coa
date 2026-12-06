# Broodlord Lashlayer (Blackwing Lair, 2026-11-29)

Creature 12017, encounter 2 (`DATA_BROODLORD_LASHLAYER`). Output:
`modules/mod-coa-pet-battles/data/sql/db-world/rev_20261129_14_coa_pet_boss_broodlord_lashlayer.sql`; balance fixture
`modules/mod-coa-pet-battles/tests/fixtures/boss_broodlord_lashlayer.txt`. Peers: the eight Blackwing Lair bosses by
`coa_boss_flex` health (no `coa_boss` rows on map 469; owner, 2026-11-29). Stat rule and pilot:
[lucifron.md](lucifron.md).

## Facts (isolated test server `acore_world`, every pending update applied)

| Input | Value |
|---|---|
| Creature type | 2 Dragonkin → family Dragonkin (1) |
| Script | `boss_broodlord_coa` (no `coa_boss` row): spells from the script's events; facts passed with `--facts` |
| Stats (power, speed, stamina) | 407, 451, 581 |

## Live spells

| idx | Spell | Followed | Timing (first / period) |
|---|---|---|---|
| 0 | Arcane Bolt 2101036 | — | 2 s / 2 s |
| 1 | Fierce Blow 975011 | — | 6 s / 8.5 s |
| 2 | Cleave 2100004 | — | 8 s / 8 s |
| 3 | Mortal Strike 24573 | — | 15 s / 15 s |
| 4 | Blast Wave 2101040 | — | 20 s / 20 s |
| 5 | Knock Away 25778 | — | 30 s / 30 s |

## Picks

| Slot / option | Boss spell | Numbers from | Why |
|---|---|---|---|
| 0 / 1 | Arcane Bolt | 114 Beam (Magic) | arcane bolt at range: an arcane beam hit |
| 1 / 1 | Mortal Strike | 792 Darkflame (Elemental) | weapon strike that reduces healing: hit plus healing received reduced |
| 2 / 1 | Blast Wave | 1738 Chaos Nova (Elemental) | fire wave around him (knockback and slow dropped): active plus backline |
| 0 / 2 | Cleave | 2346 Swipe (Beast) | cone weapon cleave: active plus backline |
| 1 / 2 | Fierce Blow | 349 Smash (Beast) | plain melee hit |
| 2 / 2 | Knock Away | 2214 Tail Smash (Beast) | knocks the target away: hit that forces a swap |

The boss always fights with the option-1 abilities (Arcane Bolt, Mortal Strike, Blast Wave).

## Ids

Kit 5100120; abilities 5100121–5100126; stand-in 9812017 (template copied from 12017).

## Balance (multipliers 1, `CoAPetBattlesBossBalance`, 200 seeded battles each)

| Opponent | Player wins | Boss wins | Average rounds |
|---|---|---|---|
| Random level-25 rare teams of three | 95 | 105 | 11.1 |
| Single random level-25 rare pets | 0 | 200 | 3.3 |

Reported to the owner, not tuned.

## Open points

- Blast Wave's slow and knockback are not kept.
