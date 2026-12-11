SELECT IF(EXISTS(
    SELECT 1 FROM `INFORMATION_SCHEMA`.`COLUMNS`
    WHERE `TABLE_SCHEMA` = DATABASE() AND `TABLE_NAME` = 'coa_mythic_tbc_item' AND `COLUMN_NAME` = 'expansion'
), 'DO 0', 'ALTER TABLE `coa_mythic_tbc_item` ADD COLUMN `expansion` TINYINT UNSIGNED NOT NULL DEFAULT 1') INTO @mythic_expansion_ddl;
PREPARE mythic_expansion_stmt FROM @mythic_expansion_ddl;
EXECUTE mythic_expansion_stmt;
DEALLOCATE PREPARE mythic_expansion_stmt;

START TRANSACTION;
INSERT INTO `item_template` (`entry`, `class`, `subclass`, `SoundOverrideSubclass`, `name`, `displayid`, `Quality`, `Flags`, `FlagsExtra`, `BuyCount`, `BuyPrice`, `SellPrice`, `InventoryType`, `AllowableClass`, `AllowableRace`, `ItemLevel`, `RequiredLevel`, `RequiredSkill`, `RequiredSkillRank`, `requiredspell`, `requiredhonorrank`, `RequiredCityRank`, `RequiredReputationFaction`, `RequiredReputationRank`, `maxcount`, `stackable`, `ContainerSlots`, `stat_type1`, `stat_value1`, `stat_type2`, `stat_value2`, `stat_type3`, `stat_value3`, `stat_type4`, `stat_value4`, `stat_type5`, `stat_value5`, `stat_type6`, `stat_value6`, `stat_type7`, `stat_value7`, `stat_type8`, `stat_value8`, `stat_type9`, `stat_value9`, `stat_type10`, `stat_value10`, `ScalingStatDistribution`, `ScalingStatValue`, `dmg_min1`, `dmg_max1`, `dmg_type1`, `dmg_min2`, `dmg_max2`, `dmg_type2`, `armor`, `holy_res`, `fire_res`, `nature_res`, `frost_res`, `shadow_res`, `arcane_res`, `delay`, `ammo_type`, `RangedModRange`, `spellid_1`, `spelltrigger_1`, `spellcharges_1`, `spellppmRate_1`, `spellcooldown_1`, `spellcategory_1`, `spellcategorycooldown_1`, `spellid_2`, `spelltrigger_2`, `spellcharges_2`, `spellppmRate_2`, `spellcooldown_2`, `spellcategory_2`, `spellcategorycooldown_2`, `spellid_3`, `spelltrigger_3`, `spellcharges_3`, `spellppmRate_3`, `spellcooldown_3`, `spellcategory_3`, `spellcategorycooldown_3`, `spellid_4`, `spelltrigger_4`, `spellcharges_4`, `spellppmRate_4`, `spellcooldown_4`, `spellcategory_4`, `spellcategorycooldown_4`, `spellid_5`, `spelltrigger_5`, `spellcharges_5`, `spellppmRate_5`, `spellcooldown_5`, `spellcategory_5`, `spellcategorycooldown_5`, `bonding`, `description`, `PageText`, `LanguageID`, `PageMaterial`, `startquest`, `lockid`, `Material`, `sheath`, `RandomProperty`, `RandomSuffix`, `block`, `itemset`, `MaxDurability`, `area`, `Map`, `BagFamily`, `TotemCategory`, `socketColor_1`, `socketContent_1`, `socketColor_2`, `socketContent_2`, `socketColor_3`, `socketContent_3`, `socketBonus`, `GemProperties`, `RequiredDisenchantSkill`, `ArmorDamageModifier`, `duration`, `ItemLimitCategory`, `HolidayId`, `ScriptName`, `DisenchantID`, `FoodType`, `minMoneyLoot`, `maxMoneyLoot`, `flagsCustom`, `VerifiedBuild`)
SELECT `prototype`.`entry` + 100, `prototype`.`class`, `prototype`.`subclass`, `prototype`.`SoundOverrideSubclass`, 'Mythical Cache (WotLK)', `prototype`.`displayid`, `prototype`.`Quality`, `prototype`.`Flags`, `prototype`.`FlagsExtra`, `prototype`.`BuyCount`, `prototype`.`BuyPrice`, `prototype`.`SellPrice`, `prototype`.`InventoryType`, `prototype`.`AllowableClass`, `prototype`.`AllowableRace`, `prototype`.`ItemLevel`, `prototype`.`RequiredLevel`, `prototype`.`RequiredSkill`, `prototype`.`RequiredSkillRank`, `prototype`.`requiredspell`, `prototype`.`requiredhonorrank`, `prototype`.`RequiredCityRank`, `prototype`.`RequiredReputationFaction`, `prototype`.`RequiredReputationRank`, `prototype`.`maxcount`, `prototype`.`stackable`, `prototype`.`ContainerSlots`, `prototype`.`stat_type1`, `prototype`.`stat_value1`, `prototype`.`stat_type2`, `prototype`.`stat_value2`, `prototype`.`stat_type3`, `prototype`.`stat_value3`, `prototype`.`stat_type4`, `prototype`.`stat_value4`, `prototype`.`stat_type5`, `prototype`.`stat_value5`, `prototype`.`stat_type6`, `prototype`.`stat_value6`, `prototype`.`stat_type7`, `prototype`.`stat_value7`, `prototype`.`stat_type8`, `prototype`.`stat_value8`, `prototype`.`stat_type9`, `prototype`.`stat_value9`, `prototype`.`stat_type10`, `prototype`.`stat_value10`, `prototype`.`ScalingStatDistribution`, `prototype`.`ScalingStatValue`, `prototype`.`dmg_min1`, `prototype`.`dmg_max1`, `prototype`.`dmg_type1`, `prototype`.`dmg_min2`, `prototype`.`dmg_max2`, `prototype`.`dmg_type2`, `prototype`.`armor`, `prototype`.`holy_res`, `prototype`.`fire_res`, `prototype`.`nature_res`, `prototype`.`frost_res`, `prototype`.`shadow_res`, `prototype`.`arcane_res`, `prototype`.`delay`, `prototype`.`ammo_type`, `prototype`.`RangedModRange`, `prototype`.`spellid_1`, `prototype`.`spelltrigger_1`, `prototype`.`spellcharges_1`, `prototype`.`spellppmRate_1`, `prototype`.`spellcooldown_1`, `prototype`.`spellcategory_1`, `prototype`.`spellcategorycooldown_1`, `prototype`.`spellid_2`, `prototype`.`spelltrigger_2`, `prototype`.`spellcharges_2`, `prototype`.`spellppmRate_2`, `prototype`.`spellcooldown_2`, `prototype`.`spellcategory_2`, `prototype`.`spellcategorycooldown_2`, `prototype`.`spellid_3`, `prototype`.`spelltrigger_3`, `prototype`.`spellcharges_3`, `prototype`.`spellppmRate_3`, `prototype`.`spellcooldown_3`, `prototype`.`spellcategory_3`, `prototype`.`spellcategorycooldown_3`, `prototype`.`spellid_4`, `prototype`.`spelltrigger_4`, `prototype`.`spellcharges_4`, `prototype`.`spellppmRate_4`, `prototype`.`spellcooldown_4`, `prototype`.`spellcategory_4`, `prototype`.`spellcategorycooldown_4`, `prototype`.`spellid_5`, `prototype`.`spelltrigger_5`, `prototype`.`spellcharges_5`, `prototype`.`spellppmRate_5`, `prototype`.`spellcooldown_5`, `prototype`.`spellcategory_5`, `prototype`.`spellcategorycooldown_5`, `prototype`.`bonding`, `prototype`.`description`, `prototype`.`PageText`, `prototype`.`LanguageID`, `prototype`.`PageMaterial`, `prototype`.`startquest`, `prototype`.`lockid`, `prototype`.`Material`, `prototype`.`sheath`, `prototype`.`RandomProperty`, `prototype`.`RandomSuffix`, `prototype`.`block`, `prototype`.`itemset`, `prototype`.`MaxDurability`, `prototype`.`area`, `prototype`.`Map`, `prototype`.`BagFamily`, `prototype`.`TotemCategory`, `prototype`.`socketColor_1`, `prototype`.`socketContent_1`, `prototype`.`socketColor_2`, `prototype`.`socketContent_2`, `prototype`.`socketColor_3`, `prototype`.`socketContent_3`, `prototype`.`socketBonus`, `prototype`.`GemProperties`, `prototype`.`RequiredDisenchantSkill`, `prototype`.`ArmorDamageModifier`, `prototype`.`duration`, `prototype`.`ItemLimitCategory`, `prototype`.`HolidayId`, `prototype`.`ScriptName`, `prototype`.`DisenchantID`, `prototype`.`FoodType`, `prototype`.`minMoneyLoot`, `prototype`.`maxMoneyLoot`, `prototype`.`flagsCustom`, `prototype`.`VerifiedBuild`
FROM `item_template` AS `prototype` WHERE `prototype`.`entry` BETWEEN 10300001 AND 10300012
ON DUPLICATE KEY UPDATE `item_template`.`entry` = VALUES(`entry`);

DELETE FROM `item_dbc` WHERE `ID` BETWEEN 10300101 AND 10300112;
INSERT INTO `item_dbc` (`ID`, `ClassID`, `SubclassID`, `Sound_Override_Subclassid`,
    `Material`, `DisplayInfoID`, `InventoryType`, `SheatheType`)
SELECT `entry`, `class`, `subclass`, `SoundOverrideSubclass`, `Material`, `displayid`, `InventoryType`, `sheath`
FROM `item_template` WHERE `entry` BETWEEN 10300101 AND 10300112;

UPDATE `coa_mythic_tbc_item`
SET `expansion` = 2,
    `cache_item` = IF(`cache_item` BETWEEN 10300001 AND 10300012, `cache_item` + 100, `cache_item`)
WHERE `base_item` IN (
    10420390, 10420391, 10420392, 10421405, 10421406, 10421407, 10421408, 10421409, 10421410, 10421411,
    10421412, 10421413, 10421414, 10421415, 10421416, 10421417, 10421418, 10421419, 10421420, 10421421,
    10421422, 10421423, 10421424, 10421425, 10421426, 10421427, 10421428, 10421429, 10421430, 10421431,
    10421432, 10421433, 10421434, 10421435, 10421436, 10421437, 10421438, 10421439, 10421440, 10421441,
    10421444, 10421445, 10421446, 10421447, 10421448, 10421449, 10421450, 10421451, 10421452, 10421453,
    10421454, 10421455, 10421456, 10421457, 10421458, 10421459, 10421462, 10421463, 10421464, 10421465,
    10421466, 10421467, 10421468, 10421469, 10421470, 10421471, 10421472, 10421474, 10421475, 10421476,
    10421477, 10421478, 10421479, 10421480, 10421481, 10421485, 10421486, 10421487, 10421488, 10421489,
    10421490, 10421491, 10421492, 10421493, 10421494, 10421495, 10421496, 10421497, 10421498, 10421499,
    10421500, 10421501, 10421502, 10421503, 10421504, 10421508, 10421509, 10421510, 10421511, 10421512,
    10421513, 10421514, 10421515, 10421516, 10421517, 10421518, 10421519, 10421520, 10421521, 10421522,
    10421523, 10421526, 10421527, 10421528, 10421529, 10421530, 10421531, 10421532, 10421533, 10421534,
    10421535, 10421536, 10421537, 10421538, 10421539, 10421540, 10421541, 10421542, 10421543, 10421544,
    10421545, 10421549, 10421550, 10421551, 10421552, 10421553, 10421554, 10421555, 10421556, 10421557,
    10421558, 10421559, 10421560, 10421561, 10421562, 10421563, 10421567, 10421568, 10421569, 10421570,
    10421571, 10421572, 10421573, 10421574, 10421575, 10421576, 10421577, 10421578, 10421579, 10421580,
    10421581, 10421582, 10421583, 10421584, 10421585, 10421586, 10421587, 10421588, 10421589, 10421590,
    10421591, 10421592, 10421593, 10421594, 10421595, 10421596, 10421597, 10421598, 10421599, 10421600,
    10421601, 10421602, 10421603, 10421604, 10421605, 10421646, 10421650, 10421653, 10421660, 10421676,
    10421678, 10421685, 10421686, 10421688, 10421689, 10421690, 10421691, 10421692, 10421693, 10421694,
    10421695, 10421696, 10421697, 10421698, 10421699, 10421700, 10421701, 10421702, 10421703, 10421707,
    10421708, 10421709, 10421710, 10421711, 10421712, 10421713, 10421714, 10421715, 10421716, 10421717,
    10421718, 10421719, 10421720, 10421721, 10421734, 10421735, 10421736, 10421737, 10421749, 10421764,
    10421793, 10421794, 10421795, 10421796, 10421797, 10421798, 10421799, 10421800, 10421804, 10421805,
    10421806, 10421807, 10421814, 10421815, 10421816, 10421817, 10421818, 10421819, 10421820, 10421821,
    10421822, 10421823, 10421824, 10421885, 10421921, 10421922, 10421923, 10421924, 10421925, 10421926,
    10421927, 10421928, 10421929, 10421930, 10421931, 10421932, 10421933, 10421934, 10421935, 10421936,
    10421937, 10421938, 10421939, 10421940, 10421941, 10421942, 10421943, 10421944, 10421945, 10421946,
    10421947, 10421948, 10421949, 10421950, 10421951, 10421952, 10421953, 10421954, 10421955, 10421956,
    10421957, 10422028, 10422029, 10422030, 10422031, 10422032, 10422033, 10422034, 10422035, 10422036,
    10422037, 10422038, 10422039, 10422040, 10422041, 10422042, 10422043, 10422044, 10422045, 10422046,
    10422047, 10422048, 10422049, 10422050, 10422051, 10422052, 10422053, 10422054, 10422055, 10422056,
    10422057, 10422058, 10422059, 10422060, 10422061, 10422062, 10422063, 10422064, 10422065, 10422066,
    10422067, 10422068, 10422069, 10422070, 10422071, 10422072, 10422073, 10422074, 10422075, 10422076,
    10422077, 10422078, 10422079, 10422080, 10422081, 10422082, 10422083, 10422084, 10422085, 10422086,
    10422087, 10422088, 10422089, 10422090, 10422091, 10422092, 10422093
);
COMMIT;
