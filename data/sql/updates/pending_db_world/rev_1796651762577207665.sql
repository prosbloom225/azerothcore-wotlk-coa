-- Baron Geddon's Melt Through: -60% damage on every difficulty. Its 80 ms Fire tick (2105757, triggered by
-- 2105756) hits for 500 in the DBC on all modes; it now hits for 200.
DELETE FROM `coa_spell_fix` WHERE `spell_id` = 2105757 AND `effect_index` = 0;
INSERT INTO `coa_spell_fix` (`spell_id`, `effect_index`, `value`, `comment`) VALUES
(2105757, 0, 200, 'Melt Through (Baron Geddon) tick: DBC 500, cut by 60% by the realm owner');
