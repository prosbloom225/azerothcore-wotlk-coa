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

-- Quest items (starters, items given on accept, objective items) gated above 60: required level 60.
-- Gear and trade goods a quest asks for keep their level.
UPDATE `item_template` SET `RequiredLevel` = 60
WHERE `RequiredLevel` BETWEEN 61 AND 99 AND `entry` IN (
    18566, 24367, 24504, 24558, 24559, 25459, 25705, 25706, 28598, 29233, 29234, 29235, 29236, 29476, 29738,
    29778, 30431, 30579, 30756, 31120, 31239, 31241, 31345, 31360, 31363, 31366, 31384, 31387, 31489, 31707,
    31750, 31890, 31891, 31907, 31914, 32385, 32386, 32405, 32459, 32523, 32621, 32726, 33102, 33121, 33289,
    33314, 33345, 33347, 33961, 33962, 34090, 34091, 34475, 34489, 34777, 34815, 34984, 35648, 35723, 36742,
    36744, 36746, 36756, 36780, 36855, 36856, 36940, 36958, 37432, 37830, 37833, 38321, 38660, 38673, 38678,
    38701, 39165, 39238, 40666, 41267, 41556, 42203, 42772, 43242, 43297, 43512, 44569, 44577, 44651, 44725,
    46004, 46052, 46053, 46955, 48679, 48681, 49643, 49644, 49667, 49676, 50379, 50380, 122561, 122562, 3144569,
    3144577, 3244569, 3244577, 3344569, 3344577);
