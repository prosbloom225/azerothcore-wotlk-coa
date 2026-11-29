# Boss pet conversion rules

These rules are fixed by the owner's design (2026-11-29). `boss_pet_draft.py` applies the mechanical ones; the
skill applies the judgment ones and records them.

## Level, quality, breed, team

Level 25, quality 4 (rare, the engine cap), a breed rolled at battle start, alone against the player's team of
three. Difficulty variants share the base entry's pet.

## Family (creature type → pet family)

| Creature type | Pet family (kit `family`) |
|---|---|
| 1 Beast | Beast (7) |
| 2 Dragonkin | Dragonkin (1) |
| 4 Elemental | Elemental (6) |
| 6 Undead | Undead (3) |
| 7 Humanoid | Humanoid (0) |
| 8 Critter | Critter (4) |
| 9 Mechanical | Mechanical (9) |
| 3 Demon, 5 Giant, others | ask the user |

## Stats (raid stats → kit modifiers)

- Inputs at difficulty 0: health = `coa_boss_flex.hp_d0`, damage = `creature_template.DamageModifier`, speed =
  1 / `creature_template.BaseAttackTime`.
- Peers: the `coa_boss` bosses spawned on the same map (the boss included).
- `ratio = value / mean(peer values)` for each of the three inputs.
- `budget = 2000 × health / max(peer health)`; 2000 is the largest stat total among existing kits, so the strongest
  boss of an instance gets it and weaker bosses proportionally less.
- power = budget × r_damage / Σr, speed = budget × r_speed / Σr, stamina = budget × r_health / Σr, rounded.
- No peers: 2000 split evenly.
- The global and per-boss multipliers (health, damage) apply on top at battle time; they start at 1.

## Abilities

- Source: the live kit `coa_boss_schedule` (`spell_d0`, `effect_d0`), which `coa_boss_ai` casts. Only a boss
  without a schedule uses its script's `DoCast*` calls, `creature_template_spell` and `smart_scripts`.
- Follow placeholder and dummy spells to the spell that does the work: schedule `effect`, `coa_spell_damage_info`
  (`info_d0`), triggered spells.
- Kinds (by DBC effects): `direct_damage`, `delayed_damage` (one trigger at the end of the aura), `periodic_damage`,
  `control` (stun, fear, root, silence, pacify), `debuff` (an aura on enemies), `buff` (an aura on the caster),
  `heal`, `unknown` (decide by hand).
- Numbers are never invented: each boss ability copies the turns and effects (points, accuracy, duration, cooldown)
  of one existing pet ability of the same kind. The boss keeps its spell's name, icon and visual; the tooltip is the
  source's tooltip template, so the numbers shown are the copied ones.
- A boss effect without a pet-battle equivalent (for example a mana-cost increase) takes the closest debuff shape;
  write down which and why.

## Ids

Kit id = ability base; abilities = base + 1, 2, ...; stand-in entry = 9800000 + boss entry, or an explicit entry in
9850000–9899999 for boss entries above 49999.
