-- Manastorm.dbc has no Wrath rows. Keep the native identities of unused duplicate Outland
-- segments and override only their physical rooms and objectives for both tracks.
START TRANSACTION;

DELETE FROM `game_tele`
WHERE `id` BETWEEN 19660 AND 19675 AND `name` LIKE 'Manastorm_Wrath_%';

INSERT INTO `game_tele` (`id`, `position_x`, `position_y`, `position_z`, `orientation`, `map`, `name`)
VALUES
(19660, 217.6344, 218.0612, 40.9423, 3.83972, 574, 'Manastorm_Wrath_Keleseth'),
(19661, 379.1542, -324.3967, 104.5797, 1.22173, 575, 'Manastorm_Wrath_Ymiron'),
(19662, 289.5336, -242.6223, -9.0942, 2.53073, 576, 'Manastorm_Wrath_Ormorok'),
(19663, 977.8642, 1056.7446, 360.0606, 3.49066, 578, 'Manastorm_Wrath_Drakos'),
(19664, 2345.8933, 1229.3238, 130.7392, 4.88692, 595, 'Manastorm_Wrath_Meathook'),
(19665, 867.1454, 645.4778, 191.0026, 2.44346, 599, 'Manastorm_Wrath_Maiden'),
(19666, -260.6193, -628.6332, 27.2121, 4.53786, 600, 'Manastorm_Wrath_Trollgore'),
(19667, 532.5233, 680.1036, 775.5624, 4.62512, 601, 'Manastorm_Wrath_Krikthir'),
(19668, 1154.47, 33.8305, 60.7889, 0.0, 602, 'Manastorm_Wrath_Loken'),
(19669, 1785.9938, 838.5388, 124.9756, 4.27606, 604, 'Manastorm_Wrath_Moorabi'),
(19670, 1852.8422, 779.6176, 39.4465, 4.45059, 608, 'Manastorm_Wrath_Lavanthor'),
(19671, 648.3782, -911.0237, 25.8329, 0.17453, 619, 'Manastorm_Wrath_Nadox'),
(19672, 5273.6746, 2502.2924, 686.1062, 0.17453, 632, 'Manastorm_Wrath_Bronjahm'),
(19673, 744.021, 591.2718, 411.8579, 1.48353, 650, 'Manastorm_Wrath_BlackKnight'),
(19674, 709.348, -247.5792, 527.4495, 1.48353, 658, 'Manastorm_Wrath_Garfrost'),
(19675, 5314.2302, 2019.7454, 707.7815, 2.79253, 668, 'Manastorm_Wrath_Falric');

UPDATE `manastorm_segment`
SET `runtime_map_id` = 574, `runtime_map_override_enabled` = 1, `runtime_objective_creature_entry` = 23953,
    `start_game_tele_id` = 19660, `chaotic_link_stacks` = 0, `flags` = (`flags` | 1), `enabled` = 1
WHERE `map_id` = 543 AND `objective_creature_entry` = 17308
  AND ((`segment_id` = 973 AND `difficulty` = 0 AND `dungeon_encounter_id` = 394)
    OR (`segment_id` = 1055 AND `difficulty` = 2 AND `dungeon_encounter_id` = 916));

UPDATE `manastorm_segment`
SET `runtime_map_id` = 575, `runtime_map_override_enabled` = 1, `runtime_objective_creature_entry` = 26861,
    `start_game_tele_id` = 19661, `chaotic_link_stacks` = 0, `flags` = (`flags` | 1), `enabled` = 1
WHERE `map_id` = 542 AND `objective_creature_entry` = 17377
  AND ((`segment_id` = 977 AND `difficulty` = 0 AND `dungeon_encounter_id` = 405)
    OR (`segment_id` = 1058 AND `difficulty` = 2 AND `dungeon_encounter_id` = 927));

UPDATE `manastorm_segment`
SET `runtime_map_id` = 576, `runtime_map_override_enabled` = 1, `runtime_objective_creature_entry` = 26794,
    `start_game_tele_id` = 19662, `chaotic_link_stacks` = 0, `flags` = (`flags` | 1), `enabled` = 1
WHERE `map_id` = 540 AND `objective_creature_entry` = 16807
  AND ((`segment_id` = 980 AND `difficulty` = 0 AND `dungeon_encounter_id` = 407)
    OR (`segment_id` = 1061 AND `difficulty` = 2 AND `dungeon_encounter_id` = 921));

UPDATE `manastorm_segment`
SET `runtime_map_id` = 578, `runtime_map_override_enabled` = 1, `runtime_objective_creature_entry` = 27654,
    `start_game_tele_id` = 19663, `chaotic_link_stacks` = 0, `flags` = (`flags` | 1), `enabled` = 1
WHERE `map_id` = 553 AND `objective_creature_entry` = 17975
  AND ((`segment_id` = 987 AND `difficulty` = 0 AND `dungeon_encounter_id` = 505)
    OR (`segment_id` = 1068 AND `difficulty` = 2 AND `dungeon_encounter_id` = 946));

UPDATE `manastorm_segment`
SET `runtime_map_id` = 595, `runtime_map_override_enabled` = 1, `runtime_objective_creature_entry` = 26529,
    `start_game_tele_id` = 19664, `chaotic_link_stacks` = 0, `flags` = (`flags` | 1), `enabled` = 1
WHERE `map_id` = 553 AND `objective_creature_entry` = 17978
  AND ((`segment_id` = 988 AND `difficulty` = 0 AND `dungeon_encounter_id` = 507)
    OR (`segment_id` = 1069 AND `difficulty` = 2 AND `dungeon_encounter_id` = 947));

UPDATE `manastorm_segment`
SET `runtime_map_id` = 599, `runtime_map_override_enabled` = 1, `runtime_objective_creature_entry` = 27975,
    `start_game_tele_id` = 19665, `chaotic_link_stacks` = 0, `flags` = (`flags` | 1), `enabled` = 1
WHERE `map_id` = 553 AND `objective_creature_entry` = 17977
  AND ((`segment_id` = 990 AND `difficulty` = 0 AND `dungeon_encounter_id` = 511)
    OR (`segment_id` = 1071 AND `difficulty` = 2 AND `dungeon_encounter_id` = 949));

UPDATE `manastorm_segment`
SET `runtime_map_id` = 600, `runtime_map_override_enabled` = 1, `runtime_objective_creature_entry` = 26630,
    `start_game_tele_id` = 19666, `chaotic_link_stacks` = 0, `flags` = (`flags` | 1), `enabled` = 1
WHERE `map_id` = 552 AND `objective_creature_entry` = 20886
  AND ((`segment_id` = 996 AND `difficulty` = 0 AND `dungeon_encounter_id` = 498)
    OR (`segment_id` = 1077 AND `difficulty` = 2 AND `dungeon_encounter_id` = 943));

UPDATE `manastorm_segment`
SET `runtime_map_id` = 601, `runtime_map_override_enabled` = 1, `runtime_objective_creature_entry` = 28684,
    `start_game_tele_id` = 19667, `chaotic_link_stacks` = 0, `flags` = (`flags` | 1), `enabled` = 1
WHERE `map_id` = 552 AND `objective_creature_entry` = 20885
  AND ((`segment_id` = 998 AND `difficulty` = 0 AND `dungeon_encounter_id` = 496)
    OR (`segment_id` = 1079 AND `difficulty` = 2 AND `dungeon_encounter_id` = 942));

UPDATE `manastorm_segment`
SET `runtime_map_id` = 602, `runtime_map_override_enabled` = 1, `runtime_objective_creature_entry` = 28923,
    `start_game_tele_id` = 19668, `chaotic_link_stacks` = 0, `flags` = (`flags` | 1), `enabled` = 1
WHERE `map_id` = 554 AND `objective_creature_entry` = 19221
  AND ((`segment_id` = 1002 AND `difficulty` = 0 AND `dungeon_encounter_id` = 515)
    OR (`segment_id` = 1083 AND `difficulty` = 2 AND `dungeon_encounter_id` = 951));

UPDATE `manastorm_segment`
SET `runtime_map_id` = 604, `runtime_map_override_enabled` = 1, `runtime_objective_creature_entry` = 29305,
    `start_game_tele_id` = 19669, `chaotic_link_stacks` = 0, `flags` = (`flags` | 1), `enabled` = 1
WHERE `map_id` = 554 AND `objective_creature_entry` = 19220
  AND ((`segment_id` = 1004 AND `difficulty` = 0 AND `dungeon_encounter_id` = 517)
    OR (`segment_id` = 1085 AND `difficulty` = 2 AND `dungeon_encounter_id` = 952));

UPDATE `manastorm_segment`
SET `runtime_map_id` = 608, `runtime_map_override_enabled` = 1, `runtime_objective_creature_entry` = 29312,
    `start_game_tele_id` = 19670, `chaotic_link_stacks` = 0, `flags` = (`flags` | 1), `enabled` = 1
WHERE `map_id` = 558 AND `objective_creature_entry` = 18373
  AND ((`segment_id` = 1007 AND `difficulty` = 0 AND `dungeon_encounter_id` = 202)
    OR (`segment_id` = 1088 AND `difficulty` = 2 AND `dungeon_encounter_id` = 965));

UPDATE `manastorm_segment`
SET `runtime_map_id` = 619, `runtime_map_override_enabled` = 1, `runtime_objective_creature_entry` = 29309,
    `start_game_tele_id` = 19671, `chaotic_link_stacks` = 0, `flags` = (`flags` | 1), `enabled` = 1
WHERE `map_id` = 557 AND `objective_creature_entry` = 18343
  AND ((`segment_id` = 1015 AND `difficulty` = 0 AND `dungeon_encounter_id` = 204)
    OR (`segment_id` = 1096 AND `difficulty` = 2 AND `dungeon_encounter_id` = 961));

UPDATE `manastorm_segment`
SET `runtime_map_id` = 632, `runtime_map_override_enabled` = 1, `runtime_objective_creature_entry` = 36497,
    `start_game_tele_id` = 19672, `chaotic_link_stacks` = 0, `flags` = (`flags` | 1), `enabled` = 1
WHERE `map_id` = 557 AND `objective_creature_entry` = 18344
  AND ((`segment_id` = 1018 AND `difficulty` = 0 AND `dungeon_encounter_id` = 205)
    OR (`segment_id` = 1099 AND `difficulty` = 2 AND `dungeon_encounter_id` = 963));

UPDATE `manastorm_segment`
SET `runtime_map_id` = 650, `runtime_map_override_enabled` = 1, `runtime_objective_creature_entry` = 35451,
    `start_game_tele_id` = 19673, `chaotic_link_stacks` = 0, `flags` = (`flags` | 1), `enabled` = 1
WHERE `map_id` = 556 AND `objective_creature_entry` = 18473
  AND ((`segment_id` = 1022 AND `difficulty` = 0 AND `dungeon_encounter_id` = 207)
    OR (`segment_id` = 1103 AND `difficulty` = 2 AND `dungeon_encounter_id` = 959));

UPDATE `manastorm_segment`
SET `runtime_map_id` = 658, `runtime_map_override_enabled` = 1, `runtime_objective_creature_entry` = 36494,
    `start_game_tele_id` = 19674, `chaotic_link_stacks` = 0, `flags` = (`flags` | 1), `enabled` = 1
WHERE `map_id` = 555 AND `objective_creature_entry` = 18731
  AND ((`segment_id` = 1024 AND `difficulty` = 0 AND `dungeon_encounter_id` = 208)
    OR (`segment_id` = 1105 AND `difficulty` = 2 AND `dungeon_encounter_id` = 953));

UPDATE `manastorm_segment`
SET `runtime_map_id` = 668, `runtime_map_override_enabled` = 1, `runtime_objective_creature_entry` = 38112,
    `start_game_tele_id` = 19675, `chaotic_link_stacks` = 0, `flags` = (`flags` | 1), `enabled` = 1
WHERE `map_id` = 555 AND `objective_creature_entry` = 18732
  AND ((`segment_id` = 1028 AND `difficulty` = 0 AND `dungeon_encounter_id` = 210)
    OR (`segment_id` = 1109 AND `difficulty` = 2 AND `dungeon_encounter_id` = 955));

COMMIT;
