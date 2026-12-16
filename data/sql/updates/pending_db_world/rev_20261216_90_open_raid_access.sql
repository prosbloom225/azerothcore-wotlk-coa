-- Lothos Riftwaker and the Orb of Command
DELETE FROM `conditions`
WHERE `SourceTypeOrReferenceId` = 15 AND `SourceEntry` = 0 AND `SourceId` = 0
  AND `ConditionTypeOrReference` = 8 AND `NegativeCondition` = 0
  AND ((`SourceGroup` = 5750 AND `ConditionValue1` IN (7848, 7487))
    OR (`SourceGroup` = 6001 AND `ConditionValue1` = 7761));

-- Ascended Molten Core
DELETE FROM `dungeon_access_requirements`
WHERE `dungeon_access_id` = 124 AND `requirement_type` = 1 AND `requirement_id` IN (7848, 7487);
