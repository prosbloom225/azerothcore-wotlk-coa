-- Flask of the North grants spell power, attack power and Strength together.
-- Only the spell power aura (67016) occupies the Battle and Guardian elixir groups; the other two leave with it.
DELETE FROM `spell_group` WHERE `id` IN (1, 2) AND `spell_id` IN (67017, 67018);

DELETE FROM `spell_linked_spell` WHERE `spell_trigger` = -67016 AND `spell_effect` IN (-67017, -67018) AND `type` = 0;
INSERT INTO `spell_linked_spell` (`spell_trigger`, `spell_effect`, `type`, `comment`) VALUES
(-67016, -67017, 0, 'Flask of the North: remove attack power with spell power'),
(-67016, -67018, 0, 'Flask of the North: remove Strength with spell power');
