-- Remove Horde and Alliance restrictions from profession recipes with a use spell.
UPDATE `item_template`
SET `FlagsExtra` = `FlagsExtra` & ~3
WHERE `class` = 9 AND `RequiredSkill` > 0 AND `spellid_1` > 0 AND (`FlagsExtra` & 3) <> 0;
