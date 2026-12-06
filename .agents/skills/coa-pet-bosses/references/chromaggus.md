# Chromaggus (Blackwing Lair, 2026-11-29)

Creature 14020, encounter 6 (`DATA_CHROMAGGUS`). Output:
`modules/mod-coa-pet-battles/data/sql/db-world/rev_20261129_18_coa_pet_boss_chromaggus.sql`; balance fixture
`modules/mod-coa-pet-battles/tests/fixtures/boss_chromaggus.txt`. Peers: the eight Blackwing Lair bosses by
`coa_boss_flex` health (no `coa_boss` rows on map 469; owner, 2026-11-29). Stat rule and pilot:
[lucifron.md](lucifron.md).

## Facts (isolated test server `acore_world`, every pending update applied)

| Input | Value |
|---|---|
| Creature type | 2 Dragonkin → family Dragonkin (1) |
| Script | `boss_chromaggus_coa` (no `coa_boss` row): breaths rotate through five schools every 30 s; spells from the script's tables; facts passed with `--facts` |
| Stats (power, speed, stamina) | 506, 468, 700 |

## Live spells

| idx | Spell | Followed | Timing (first / period) |
|---|---|---|---|
| 0 | Flame Breath 2111029 | — | 5 s / 10 s |
| 1 | Incinerate 2111045 | 2111046 | 10 s / 30 s |
| 2 | Brood Affliction: Red 2111012 | — | 15 s / 15 s |
| 3 | Berserk 2100213 | — | 600 s / 0 s |

## Picks

| Slot / option | Boss spell | Numbers from | Why |
|---|---|---|---|
| 0 / 1 | Flame Breath | 501 Flame Breath (Dragonkin) | fire breath (the fire school's breath): hit plus burn |
| 1 / 1 | Corrosive Acid | 447 Corrosion (Magic) | acid with damage over time: hit plus a corroding damage-over-time that raises damage taken |
| 2 / 1 | Time Lapse | 348 Bash (Beast) | freezes enemies in time: stun |
| 0 / 2 | Frost Burn | 416 Frost Shock (Elemental) | frost with a chill: hit plus a slow |
| 1 / 2 | Engulfing Shadows | 1043 Drain Blood (Undead) | shadow damage by health that heals Chromaggus: drains a share of the target's health |
| 2 / 2 | Brood Affliction: Black | 1731 Nightmare (Magic) | the black affliction reduces healing received: hit plus healing received reduced |

The boss always fights with the option-1 abilities (Flame Breath, Corrosive Acid, Time Lapse).

## Ids

Kit 5100160; abilities 5100161–5100166; stand-in 9814020 (template copied from 14020).

## Balance (multipliers 1, `CoAPetBattlesBossBalance`, 200 seeded battles each)

| Opponent | Player wins | Boss wins | Average rounds |
|---|---|---|---|
| Random level-25 rare teams of three | 147 | 53 | 12.9 |
| Single random level-25 rare pets | 0 | 200 | 4.7 |

Reported to the owner, not tuned.

## Open points

- The school rotation and the other afflictions (red, green, blue, bronze) are not separate abilities; one breath per
  school fills the slots.
- Chromatic Mutation and the adaptation auras have no pet equivalent.
