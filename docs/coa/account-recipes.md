# Account-wide profession recipes

Profession recipes are shared by every character of an account. A recipe one character learns is known to each
other character of the same account as soon as that character has the profession, the recipe's skill rank and,
for specialization recipes, the specialization.

## What is shared

- Spells of the primary professions (SkillLine category 11), Cooking (185) and First Aid (129).
- Not shared: the profession ranks and specializations themselves (spells with `SPELL_EFFECT_TRADE_SKILL`,
  `SPELL_EFFECT_SKILL` or `SPELL_EFFECT_SKILL_STEP`). Each character still trains its own ranks and chooses its own
  specialization.
- Nothing is ever removed. A character that drops a profession and takes it up again gets the recipes back.

## Who qualifies

| requirement | source |
| --- | --- |
| profession | the recipe's SkillLineAbility row |
| skill rank | the lowest of: recipe item `RequiredSkillRank` (class 9 items teaching through spell 483 or 55884), `trainer_spell.ReqSkillRank`, `skill_discovery_template.reqSkillValue`; without any of them, SkillLineAbility `MinSkillLineRank` |
| specialization | every specialization spell (a `SPELL_EFFECT_TRADE_SKILL` profession spell that is not a rank) named by the recipe item's `RequiredSpell` or the trainer row's `ReqAbility1..3` |

Reputation requirements are ignored. Race and class masks are not checked: SkillLineAbility rows that limit
recipes to the Hero class would otherwise block every CoA class, and no recipe item on this realm limits race.

## When recipes arrive

- At login, every qualifying account recipe the character lacks.
- When a profession is set or its skill rises, that profession's qualifying recipes.
- When a specialization is learned, every qualifying recipe.
- When another character of the account learns a new recipe, characters already online receive it during their
  next update, on their own map thread.

Granted recipes are learned through the normal path, so the client shows the usual "You have learned" message.

## Storage

`account_profession_recipe` (characters database) holds `(account_id, spell_id)`. The first time an account logs in
after the feature is enabled, the recipes its characters already know are copied into it; recipes of deleted
characters stay with the account.

## Configuration

`CoA.AccountRecipes.Enable` in `coa.conf` (default 1) turns the sharing on or off. The code is
`src/server/coa/AscensionAccountRecipes.cpp` with its rules in `AscensionAccountRecipesPolicy.h`.
