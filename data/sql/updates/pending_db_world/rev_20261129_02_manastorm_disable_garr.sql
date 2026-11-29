-- Disable Garr's Manastorm Endgame encounter and progression unlock.
UPDATE `manastorm_segment`
SET `enabled` = 0
WHERE `segment_id` = 611
  AND `map_id` = 409
  AND `difficulty` = 2
  AND `dungeon_encounter_id` = 4224
  AND `objective_creature_entry` = 12057;

UPDATE `manastorm_unlock`
SET `enabled` = 0
WHERE `unlock_id` = 1000265
  AND `trigger_depth` = 265
  AND `track_mask` = 2
  AND `endgame_intro_segment_id` = 611;

UPDATE `manastorm_unlock_trigger`
SET `enabled` = 0
WHERE `unlock_id` = 1000265
  AND `track` = 2
  AND `trigger_depth` = 265;

UPDATE `manastorm_unlock_grant`
SET `enabled` = 0
WHERE `unlock_id` = 1000265
  AND `grant_type` = 1
  AND `content_id` = 611;
