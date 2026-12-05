-- Eye of C'Thun and Giant Eye Tentacle beams leap only through the encounter script, not the spells' own chain targets.
DELETE FROM `spell_script_names` WHERE `spell_id` IN (26134, 2117000, 2117081) AND `ScriptName` IN ('spell_cthun_eye_beam', 'spell_cthun_eye_beam_coa');
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(2117000, 'spell_cthun_eye_beam_coa'),
(2117081, 'spell_cthun_eye_beam_coa');
