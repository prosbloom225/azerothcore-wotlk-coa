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

## Enchanting rods

Enchanting recipes also need a Runed Rod in the bags, and the 3.3.5 client checks the bags itself before it sends a
craft, so the server cannot lend a rod. Instead every enchanter of the account receives a real copy of the
account's rod.

- The account's rod is the highest Runed Rod any of its characters has owned: in the bags, the bank or the mail,
  or as the rod tier of an Ethereal Tool Dispenser. It never goes down.
- A rod is a TotemCategory.dbc tool whose mask carries the Runed Copper Rod bit (0x10) and stays inside the rod
  block 0x1FF0. Dispensers count for the rod part of their mask; only plain rods are handed out.
- Each character with Enchanting receives the best rod at or below the account's rod whose `RequiredSkillRank` the
  character's Enchanting meets (Adamantite 350, Eternium 375, Titanium 425), so a lower enchanter gets the best rod
  it can use and the next one as its skill rises.
- A character receives each rod tier once. A character that already carries or banks a rod covering that tier gets
  nothing. A sold or destroyed copy is not replaced.
- When the bags are full the character is told once and receives the rod at its next login, skill-up or account
  rod change.
- It happens at login, when Enchanting rises, and when another character of the account obtains a higher rod (on
  the next update of characters already online).

## Storage

`account_profession_recipe` (characters database) holds `(account_id, spell_id)`. The first time an account logs in
after the feature is enabled, the recipes its characters already know are copied into it; recipes of deleted
characters stay with the account.

`account_enchanting_rod` holds `(account_id, rod_mask)`, the account's highest rod mask, filled from the rods its
characters own the first time the account logs in. `character_enchanting_rod` holds `(guid, rod_mask)`, the rod
tiers a character has received; a deleted character's row is removed.

## Configuration

`CoA.AccountRecipes.Enable` in `coa.conf` (default 1) turns the sharing on or off.
`CoA.AccountRecipes.ShareEnchantingRods` (default 1) turns the rod sharing on or off; it needs
`CoA.AccountRecipes.Enable`. The code is `src/server/coa/AscensionAccountRecipes.cpp` with its rules in
`AscensionAccountRecipesPolicy.h` and `AscensionAccountRodsPolicy.h`.
