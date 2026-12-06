# Worked example: Lucifron (pilot, 2026-11-29)

Molten Core (map 409), creature 12118, encounter 0 (`DATA_LUCIFRON`, `coa_boss.boss_id` 0). Output:
`modules/mod-coa-pet-battles/data/sql/db-world/rev_20261129_01_coa_pet_boss_lucifron.sql`; balance fixture
`modules/mod-coa-pet-battles/tests/fixtures/boss_lucifron.txt` (`boss_pet_draft.py fixture`).

## Facts (production `acore_world`, read-only)

| Input | Value |
|---|---|
| Creature type | 7 Humanoid → family Humanoid (0) |
| Health (`coa_boss_flex.hp_d0`) | 588,759 |
| Damage (`DamageModifier`) | 16 |
| Attack time (`BaseAttackTime`) | 2000 |
| Script | `coa_boss_ai` (live kit `coa_boss_schedule`), not the stock `boss_lucifron` |

Peers (the `coa_boss` bosses spawned on map 409): 11988 Golemagg (1,104,793 / 20), 12056 Baron Geddon
(884,285 / 14), 12057 Garr (1,105,520 / 18), 12098 Sulfuron Harbinger (441,316 / 16), 12118 Lucifron
(588,759 / 16), 12259 Gehennas (884,118 / 16), 12264 Shazzrah (775,397 / 16); all attack every 2000 ms.

Stat rule: budget 2000 × 588,759 / 1,105,520 = 1,065; power 384, speed 398, stamina 283.

## Live spells

| idx | Spell | Followed | Kind | First / period |
|---|---|---|---|---|
| 0 | Shadow Bolt 2105212 | → 2105213 (schedule effect, school damage) | direct damage | 5.3 s / 15.1 s |
| 1 | Fierce Blow 975011 | weapon damage | direct damage | 8.4 s / 7.8 s |
| 2 | Curse of Lucifron 2105206 | → 2105207 (power cost +%, 300 s) | debuff | 18.8 s / 79.9 s |
| 3 | Suppressing Shadows 2105218 | area aura: healing done −% on enemies; landing hit 2105219 | debuff | 29.2 s / 25.1 s |
| 4 | Impending Doom 2105201 | 10 s aura, then 2105205 school damage | delayed damage | 7 s / 20 s |

## Picks

The candidates ranked by kit usage were generic (Bite, Burrow); the sources below come from searching the library
for the closest description and shape.

| Slot / option | Boss spell | Numbers from | Why |
|---|---|---|---|
| 0 / 1 | Shadow Bolt | 422 Shadow Shock (Undead) | single-target dark-energy hit, no cooldown |
| 0 / 2 | Fierce Blow | 349 Smash (Beast) | plain melee hit, the weapon-damage analogue |
| 1 / 1 | Impending Doom | 218 Curse of Doom (Undead), aura 217 | damage after several rounds = the 10 s doom |
| 1 / 2 | Suppressing Shadows | 792 Darkflame (Elemental), aura 793 | hit plus reduced healing received |
| 2 / 1 | Curse of Lucifron | 471 Weakness (Magic), aura 470 | the cost increase has no pet equivalent; a curse that lowers speed and damage done stands in |

Shadow Bolt, Impending Doom, Suppressing Shadows and the curse use the ranged presentation; Fierce Blow keeps the
melee lunge. Visual spells: 2105213, 975011, 2105201, 2105218, 2105207. The boss always fights with the three
option-1 abilities (Shadow Bolt, Impending Doom, Curse of Lucifron).

## Ids

Kit 5100000; abilities 5100001–5100005; stand-in 9812118 (template copied from 12118, faction 35, no script).

## Balance (multipliers 1, `CoAPetBattlesBossBalance`, 200 seeded battles each)

| Opponent | Player wins | Boss wins | Average rounds |
|---|---|---|---|
| Random level-25 rare teams of three | 128 | 72 | 14.8 |
| Single random level-25 rare pets | 3 | 197 | 5.3 |

One pet almost never wins; a full team wins about two times in three. Reported to the owner, not tuned.

## Open points

- The stand-in uses Lucifron's own model size (no `coa_pet_model_size` row); check the size in the gameplay run.
- Abilities keep their source's family (damage type): Shadow Bolt and Impending Doom are Undead, Fierce Blow Beast,
  Suppressing Shadows Elemental, the curse Magic.
