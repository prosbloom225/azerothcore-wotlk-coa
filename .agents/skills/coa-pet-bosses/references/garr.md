# Garr (Molten Core, 2026-11-29)

Creature 12057, encounter 3 (`DATA_GARR`). Output:
`modules/mod-coa-pet-battles/data/sql/db-world/rev_20261129_05_coa_pet_boss_garr.sql`; balance fixture
`modules/mod-coa-pet-battles/tests/fixtures/boss_garr.txt`. Peers, stat rule and the Lucifron pilot:
[lucifron.md](lucifron.md).

## Facts (isolated test server `acore_world`, every pending update applied)

| Input | Value |
|---|---|
| Creature type | 4 Elemental → family Elemental (6) |
| Script | `coa_boss_ai`, but the live schedule has only Fierce Blow. By the owner's decision (2026-11-29) the other spells come from the stock `boss_garr` script, which does not run on this realm; facts passed with `--facts` |
| Stats (power, speed, stamina) | 634, 584, 781 |

## Live spells

| idx | Spell | Followed | Timing (first / period) |
|---|---|---|---|
| 0 | Fierce Blow 975011 | — | 12 s / 8.2 s |
| 1 | Magma Shackles 19496 | — | 10 s / 15 s |
| 2 | Antimagic Pulse 19492 | — | 15 s / 20 s |
| 3 | Frenzy 19516 | — | 0 s / 0 s |

## Picks

| Slot / option | Boss spell | Numbers from | Why |
|---|---|---|---|
| 0 / 1 | Fierce Blow | 349 Smash (Beast) | plain melee hit (live schedule) |
| 1 / 1 | Magma Shackles | 912 Quicksand (Elemental) | area slow (stock script): hit plus a speed reduction |
| 2 / 1 | Frenzy | 1965 Frenzy (Elemental) | attack speed stacks when a Firesworn dies (stock script): hit plus damage dealt up |

The boss always fights with the option-1 abilities (Fierce Blow, Magma Shackles, Frenzy). Tooltip flavour words replaced
(`tooltip_replace`, numbers untouched): Magma Shackles.

## Ids

Kit 5100030; abilities 5100031–5100033; stand-in 9812057 (template copied from 12057).

## Balance (multipliers 1, `CoAPetBattlesBossBalance`, 200 seeded battles each)

| Opponent | Player wins | Boss wins | Average rounds |
|---|---|---|---|
| Random level-25 rare teams of three | 39 | 161 | 12.0 |
| Single random level-25 rare pets | 0 | 200 | 3.3 |

Reported to the owner, not tuned.

## Open points

- Antimagic Pulse (stock script, dispels enemy buffs) has no pet-battle equivalent: the library only removes the user's
  own buffs. Not picked.
- The live encounter casts only Fierce Blow; the pet's other abilities follow the stock script by decision, not the live
  fight.
- This branch disables Garr's Manastorm Endgame encounter (`rev_20261129_02`); the raid encounter and its boss pet are
  unaffected.
