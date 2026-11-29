-- Disable all Molten Core encounters in Manastorm without changing native raid content.
UPDATE `manastorm_segment`
SET `enabled` = 0
WHERE `map_id` = 409
  AND `difficulty` = 2
  AND `dungeon_encounter_id` BETWEEN 4221 AND 4229
  AND `segment_id` IN (608, 609, 610, 611, 612, 613, 614, 615, 670)
  AND `objective_creature_entry` IN (12118, 11982, 12259, 12057, 12264, 12056, 12098, 11988, 11502);
