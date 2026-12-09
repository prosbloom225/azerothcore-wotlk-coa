UPDATE `trainer_spell` SET `ReqLevel` = 60
WHERE `SpellId` IN (34091, 54197) AND `ReqLevel` > 60;

UPDATE `item_template` SET `RequiredLevel` = 60
WHERE `entry` IN (49177, 2179244, 2200036, 3001010, 3001012) AND `RequiredLevel` > 60;
