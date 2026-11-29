UPDATE `manastorm_unlock`
SET `enabled` = 1
WHERE `unlock_id` = 1000265
  AND `trigger_depth` = 265
  AND `track_mask` = 2
  AND `endgame_intro_segment_id` = 611
  AND EXISTS (SELECT 1 FROM `manastorm_segment` WHERE `segment_id` = 611 AND `enabled` = 0);
