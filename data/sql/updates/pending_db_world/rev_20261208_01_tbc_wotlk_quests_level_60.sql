-- TBC and WotLK quests: quest level and required level capped at 60 (MaxPlayerLevel).
-- Markers stay: MinLevel 100/200 (unobtainable) and 255 (disabled).
-- Level-bracket copies stay above 60 where a bracket at or below 60 already serves level 60
-- or the quest needs a battleground that opens above 60 (Eye of the Storm, Strand, Isle of Conquest).
UPDATE `quest_template` SET
    `QuestLevel` = LEAST(`QuestLevel`, 60),
    `MinLevel` = LEAST(`MinLevel`, 60)
WHERE (`MinLevel` BETWEEN 61 AND 99 OR (`QuestLevel` BETWEEN 61 AND 99 AND `MinLevel` < 100))
  AND `ID` NOT IN (
    10532, 10533, 10535, 10536,
    11954,
    24651, 24652, 24665, 24666,
    81247, 81248, 81249,
    11335, 11336, 11337, 11338, 11339, 11340, 11341, 11342,
    13405, 13407, 13427, 13428,
    14163, 14164, 14178, 14179, 14180, 14181, 14182, 14183,
    24222, 24227,
    8367, 8371, 8385, 8388, 13475, 13476, 13477, 13478);

UPDATE `quest_template_addon` SET `MaxLevel` = 60
WHERE `MaxLevel` BETWEEN 61 AND 99
  AND `ID` NOT IN (24651, 24652, 24665, 24666);
