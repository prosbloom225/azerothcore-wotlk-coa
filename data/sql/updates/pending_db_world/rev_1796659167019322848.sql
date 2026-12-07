-- Baron Geddon's Melt Through: halve its 80 ms Fire tick (2105757) again, 200 -> 100 on every difficulty
-- (DBC 500; -80% in total).
DELETE FROM `coa_spell_fix` WHERE `spell_id` = 2105757 AND `effect_index` = 0;
INSERT INTO `coa_spell_fix` (`spell_id`, `effect_index`, `value`, `comment`) VALUES
(2105757, 0, 100, 'Melt Through (Baron Geddon) tick: DBC 500, cut by 80% by the realm owner');
