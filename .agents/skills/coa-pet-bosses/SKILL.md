---
name: coa-pet-bosses
description: >-
  Convert a dungeon or raid boss into a level-25, uncapturable battle-pet version that appears at the boss's spawn
  point after its encounter, fighting with pet-battle equivalents of the boss's live abilities. Input: a boss
  (creature entry or name). Output: a pending world SQL update, a worked reference and verification. No rewards.
---

# CoA boss battle pets

Follow the target checkout's AGENTS.md and the coa-development skill. Each boss conversion is data only: the engine
feature in `modules/mod-coa-pet-battles` (boss table, spawn on encounter completion, no capture, multipliers,
victory record) already does the rest. The module is its own repository,
[prosbloom225/mod-coa-pet-battles](https://github.com/prosbloom225/mod-coa-pet-battles), cloned into `modules/`:
a boss's SQL is committed there, not in the server repository.
Read [the rules](references/rules.md) before drafting and use
[Lucifron](references/lucifron.md) as the worked example, not as approval for another boss's numbers. Every
other Molten Core boss has its own reference (`references/<boss>.md`), including the stock-script bosses.

## What the feature does (do not re-implement per boss)

- `coa_pet_boss` (world) maps a boss creature to its boss pet species, map, encounter index and level 25, with
  optional per-boss `health_multiplier` / `damage_multiplier` (NULL uses `CoAPetBattles.Boss.HealthMultiplier` /
  `.DamageMultiplier`, both 1).
- When the encounter completes (instance boss state DONE; a boss without an encounter index on death), one boss pet
  spawns at the boss's `creature` spawn point and waits until the instance resets. The first player to challenge it
  uses it up; it despawns on win, loss, forfeit or interruption. It is never capturable; pets earn normal XP.
- A win is recorded in `characters.coa_pet_boss_victory` (account, boss, wins). There is **no reward**: never add
  items, currency or Runes of Descension (375250) to a boss pet. A future reward system reads the victory table.

## Inputs

- The boss: creature entry or name. Resolve the base (difficulty 0) entry; difficulty variants are not separate pets.
- Nothing else is asked by default. Ask the user only for: a creature type without a family mapping (Demon, Giant,
  others; see the rules), a per-boss multiplier other than the global one, or a judgment the rules leave open.

## Steps

1. **Confirm the engine feature exists** in the checkout (`coa_pet_boss` schema and `src/Boss/` in the module). If
   it is missing, stop: this skill converts bosses, it does not build the feature.
2. **Collect facts** from a world database with every pending update applied (installed data wins over SQL files).
   On this realm that is the isolated test server; ask the user before starting it (`~/coa-test-server`).
   ```
   python modules/mod-coa-pet-battles/tools/pet_data/boss_pet_draft.py draft --boss <entry> \
     --dbc <dbc dir> --defaults-file <mysql defaults file> --database <world db> --out <scratch>/draft.json
   ```
   `--facts <json>` replaces the database when the facts are already exported (same shape as the draft's inputs).
   A boss without a `coa_boss` row (a stock script such as Magmadar, Majordomo, Ragnaros) gets no schedule and no
   encounter from the database: export the facts, fill `schedule` from the script's events (spell, followed
   effect, timings, a comment naming the event) and `boss.encounter` from the instance's `DATA_<BOSS>`, then
   draft with `--facts`. Without the encounter the row spawns its pet on death only.
3. **Review the draft** (`draft.json`): family, `stats` (power, speed, stamina modifiers from the stat rule), the
   peers used, and every live spell with its followed chain, classified kind and up to five candidate pet abilities.
   - Check each `unknown` kind by hand: follow the spell (DBC `--with-links`, `coa_spell_damage_info`, schedule
     `effect`, the boss's C++ script) and decide its kind; record the reason.
   - Pick **three** abilities, one per slot (0, 1, 2): most defining for the fight first, then most frequent.
     Further spells become the slots' second option (option 2). A boss with fewer than three spells fills the slot
     with its melee attack as a basic hit (a `direct_damage` candidate) named after the boss's attack.
   - For each pick choose one candidate as the numbers source; read its description and effects. Prefer the
     candidate whose duration, cooldown and target shape match the boss spell. Record the candidate id and why.
   - Fill `picks` in the draft: `slot`, `option`, `spell`, `name` (the boss spell's name), `icon` (the boss spell's
     icon name), `visual_spell` (the boss spell or its visible followed spell) and `source_ability`.
     Optional: `ranged` / `visual_mode` (`melee` for weapon strikes) and `tooltip_replace` (see the rules).
   - Icon names come from `SpellIcon.dbc` (`TextureFilename`, the part after the last `\`) by the spell's
     `SpellIconID`; `coa-dbc-viewer` cannot read `SpellIcon` by id. A spell without an icon borrows its visible
     followed spell's.
4. **Choose ids.** `--ability-base` must be a free block: above every `coa_pet_ability` id and not used by another
   boss pet (check `coa_pet_boss` rows and earlier boss files). The kit takes the base id, abilities base+1...
   A boss entry above 49999 needs `--explicit-standin` with a free entry in 9850000–9899999.
5. **Write the SQL.**
   ```
   python modules/mod-coa-pet-battles/tools/pet_data/boss_pet_draft.py sql --draft <scratch>/draft.json \
     --ability-base <id> --out modules/mod-coa-pet-battles/data/sql/db-world/rev_<date>_<NN>_coa_pet_boss_<boss>.sql
   ```
   Review the file: one boss, its species, kit, abilities, presentation, stand-in template and `coa_pet_boss` row;
   no loot, item or currency rows; the encounter index matches the instance script's `DATA_<BOSS>` and `coa_boss`.
6. **Write the reference** `references/<boss>.md`: inputs, peers, stat result, every spell's kind and chain, the
   picks with their candidate sources and reasons, ids, and open questions.
7. **Verify** with `tools/verify_all.py` only: `--stages source --base origin/main`, `--stages harness --harness
   pet_data`, the SQL linter on the new file, and a balance report (seeded simulations of the boss pet against
   level-25 rare teams; report results, do not tune the multipliers). Add the boss to `RaidBosses` in
   `tests/BossBalanceTest.cpp`; ctest hides output on success, so run the unit stage with `GTEST_OUTPUT=json:<file>`
   and read the recorded `player_wins` / `boss_wins` properties. The shared catalog seeds every boss's battles, so
   adding bosses shifts the others' numbers slightly; refresh every reference's table from the same run. The gameplay
   scenario (`apps/coa-gameplay-test`) runs on the isolated server only after the user's go-ahead.

## Boss checks before writing the row

- The boss's encounter must be set to a state other than DONE before it is completed (BossAI's reset sets
  NOT_STARTED). The core treats an instance's first state write as loading, so a script whose first write is DONE
  never spawns a pet; such a boss needs `encounter` NULL (spawn on death) or a script fix, which is a separate task.
- `OnBeforeSetBossState` runs before the core can refuse DONE (for example while a minion of a world boss lives);
  a boss with such a refusal spawns its pet early. Record it as an open point.
- A boss without a `creature` spawn (a summoned boss) needs `draft --map <instance map>`; its pet appears at the
  boss's home position.
- Never regenerate the bulk stand-in files after boss files: `sql_writer.stand_in_sql` clears every stand-in model in
  9800000–9849999, including boss stand-ins. Re-run each boss file's SQL after such a regeneration.

## Boundaries

- One boss per pending file. Never edit `coa_pet_species` rows of companions or wild pets.
- Do not add per-boss C++, SmartAI or edits to the boss's own script.
- Do not change the multipliers without the user; they are the global balance knob.
