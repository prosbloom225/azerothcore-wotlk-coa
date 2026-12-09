CREATE TABLE IF NOT EXISTS `coa_reputation_item_budget` (
    `entry` INT UNSIGNED NOT NULL,
    `faction_id` SMALLINT UNSIGNED NOT NULL,
    `original_item_level` SMALLINT UNSIGNED NOT NULL,
    `item_level` SMALLINT UNSIGNED NOT NULL,
    `pve_power` SMALLINT UNSIGNED NOT NULL,
    `pvp_power` SMALLINT UNSIGNED NOT NULL,
    PRIMARY KEY (`entry`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `coa_zone_property_mapping` (
    `zone_id` INT UNSIGNED NOT NULL,
    `entry` INT UNSIGNED NOT NULL,
    `original_property` SMALLINT UNSIGNED NOT NULL,
    `scaled_property` SMALLINT UNSIGNED NOT NULL,
    PRIMARY KEY (`zone_id`, `entry`, `original_property`)
) ENGINE=InnoDB;

START TRANSACTION;

DELETE FROM `coa_reputation_item_budget` WHERE `entry` IN (
    15040, 15100, 25536, 25537, 25538, 25823, 25824, 25825, 25826, 25827, 25828, 25835, 25836, 25838, 27749, 27750,
    27751, 27752, 29115, 29116, 29117, 29119, 29121, 29122, 29123, 29124, 29125, 29126, 29127, 29128, 29129, 29130,
    29131, 29132, 29133, 29134, 29135, 29136, 29137, 29138, 29139, 29140, 29141, 29142, 29145, 29146, 29147, 29148,
    29149, 29150, 29151, 29152, 29153, 29155, 29156, 29165, 29166, 29167, 29168, 29169, 29170, 29171, 29172, 29173,
    29174, 29175, 29176, 29177, 29179, 29180, 29181, 29182, 29183, 29184, 29185, 29276, 29277, 29278, 29279, 29280,
    29281, 29282, 29283, 29284, 29285, 29286, 29287, 29288, 29289, 29290, 29291, 29294, 29295, 29296, 29297, 29298,
    29299, 29300, 29301, 29302, 29303, 29304, 29305, 29306, 29307, 29308, 29309, 29456, 29457, 30362, 30363, 30364,
    30365, 30366, 30368, 30369, 30370, 30371, 30372, 30373, 30374, 30375, 30377, 30378, 30379, 30380, 30381, 30382,
    30383, 30384, 30386, 30394, 30395, 30396, 30397, 30521, 30522, 30830, 30832, 30834, 30835, 30836, 30841, 30859,
    30860, 30922, 30933, 30940, 30948, 30958, 30961, 31002, 31009, 31010, 31013, 32485, 32486, 32487, 32488, 32489,
    32490, 32491, 32492, 32493, 32538, 32539, 32645, 32647, 32648, 32650, 32651, 32652, 32653, 32654, 32694, 32695,
    32770, 32771, 32863, 32864, 32869, 32870, 32871, 32872, 34665, 34666, 34667, 34670, 34671, 34672, 34673, 34674,
    34675, 34676, 34677, 34678, 34679, 34680, 35328, 35329, 35330, 35331, 35332, 35333, 35334, 35335, 35336, 35337,
    35338, 35339, 35340, 35341, 35342, 35343, 35344, 35345, 35346, 35347, 35356, 35357, 35358, 35359, 35360, 35361,
    35362, 35363, 35364, 35365, 35366, 35367, 35368, 35369, 35370, 35371, 35372, 35373, 35374, 35375, 35376, 35377,
    35378, 35379, 35380, 35381, 35382, 35383, 35384, 35385, 35386, 35387, 35388, 35389, 35390, 35391, 35392, 35393,
    35394, 35395, 35402, 35403, 35404, 35405, 35406, 35407, 35408, 35409, 35410, 35411, 35412, 35413, 35414, 35415,
    35416, 35464, 35465, 35466, 35467, 35468, 35469, 35470, 35471, 35472, 35473, 35474, 35475, 35476, 35477, 35478,
    38452, 38453, 38454, 38455, 38456, 38457, 38458, 38459, 38460, 38461, 38462, 38463, 38464, 38465, 44050, 44051,
    44052, 44053, 44054, 44055, 44057, 44058, 44059, 44060, 44061, 44062, 44073, 44074, 44104, 44106, 44108, 44109,
    44110, 44111, 44112, 44116, 44117, 44118, 44120, 44121, 44122, 44123, 44166, 44167, 44170, 44171, 44173, 44174,
    44176, 44179, 44180, 44181, 44182, 44183, 44187, 44188, 44189, 44190, 44192, 44193, 44194, 44195, 44196, 44197,
    44198, 44199, 44200, 44201, 44202, 44203, 44204, 44205, 44214, 44216, 44239, 44240, 44241, 44242, 44243, 44244,
    44245, 44247, 44248, 44249, 44250, 44256, 44257, 44258, 44283, 44295, 44296, 44297, 44302, 44303, 44305, 44306,
    50375, 50376, 50377, 50378, 50384, 50386, 50387, 50388, 50397, 50398, 50399, 50400, 50401, 50402, 50403, 50404,
    52569, 52570, 52571, 52572);
INSERT INTO `coa_reputation_item_budget`
    (`entry`, `faction_id`, `original_item_level`, `item_level`, `pve_power`, `pvp_power`)
VALUES
(15040, 990, 154, 64, 20, 0),
(15100, 967, 92, 64, 20, 0),
(25536, 970, 94, 63, 48, 0),
(25537, 970, 94, 63, 96, 0),
(25538, 970, 94, 63, 48, 0),
(25823, 947, 115, 63, 48, 0),
(25824, 947, 115, 63, 20, 0),
(25825, 946, 115, 63, 48, 0),
(25826, 946, 115, 63, 20, 0),
(25827, 970, 115, 63, 20, 0),
(25828, 970, 115, 63, 48, 0),
(25835, 942, 115, 63, 96, 0),
(25836, 942, 115, 63, 48, 0),
(25838, 942, 115, 63, 38, 0),
(27749, 970, 99, 62, 96, 0),
(27750, 970, 99, 62, 96, 0),
(27751, 970, 99, 62, 96, 0),
(27752, 970, 99, 62, 96, 0),
(29115, 933, 123, 63, 45, 0),
(29116, 933, 123, 63, 38, 0),
(29117, 933, 123, 63, 38, 0),
(29119, 933, 127, 64, 20, 0),
(29121, 933, 127, 64, 48, 0),
(29122, 933, 127, 64, 38, 0),
(29123, 932, 127, 64, 20, 0),
(29124, 932, 127, 64, 48, 0),
(29125, 934, 127, 64, 48, 0),
(29126, 934, 127, 64, 20, 0),
(29127, 932, 123, 63, 38, 0),
(29128, 932, 123, 63, 20, 0),
(29129, 932, 115, 63, 38, 0),
(29130, 932, 123, 63, 96, 0),
(29131, 934, 123, 63, 38, 0),
(29132, 934, 123, 63, 20, 0),
(29133, 934, 123, 63, 96, 0),
(29134, 934, 123, 63, 25, 0),
(29135, 941, 127, 64, 38, 0),
(29136, 978, 127, 64, 38, 0),
(29137, 941, 127, 64, 96, 0),
(29138, 978, 127, 64, 96, 0),
(29139, 941, 127, 64, 20, 0),
(29140, 978, 127, 64, 20, 0),
(29141, 941, 123, 63, 38, 0),
(29142, 978, 123, 63, 38, 0),
(29145, 941, 123, 63, 20, 0),
(29146, 978, 123, 63, 20, 0),
(29147, 941, 123, 63, 25, 0),
(29148, 978, 123, 63, 25, 0),
(29149, 970, 123, 63, 45, 0),
(29150, 970, 123, 63, 48, 0),
(29151, 946, 127, 64, 45, 0),
(29152, 947, 127, 64, 45, 0),
(29153, 946, 127, 64, 48, 0),
(29155, 947, 127, 64, 48, 0),
(29156, 946, 127, 64, 48, 0),
(29165, 947, 127, 64, 48, 0),
(29166, 946, 123, 63, 96, 0),
(29167, 947, 123, 63, 96, 0),
(29168, 947, 123, 63, 20, 0),
(29169, 946, 123, 63, 20, 0),
(29170, 942, 127, 64, 48, 0),
(29171, 942, 127, 64, 96, 0),
(29172, 942, 127, 64, 20, 0),
(29173, 942, 123, 63, 20, 0),
(29174, 942, 123, 63, 38, 0),
(29175, 935, 127, 64, 48, 0),
(29176, 935, 127, 64, 48, 0),
(29177, 935, 127, 64, 20, 0),
(29179, 935, 123, 63, 20, 0),
(29180, 935, 123, 63, 25, 0),
(29181, 989, 127, 64, 20, 0),
(29182, 989, 127, 64, 48, 0),
(29183, 989, 127, 64, 20, 0),
(29184, 989, 123, 63, 38, 0),
(29185, 989, 123, 63, 48, 0),
(29276, 967, 86, 64, 20, 0),
(29277, 967, 88, 64, 20, 0),
(29278, 967, 90, 64, 20, 0),
(29279, 967, 92, 64, 20, 0),
(29280, 967, 86, 64, 20, 0),
(29281, 967, 88, 64, 20, 0),
(29282, 967, 90, 64, 20, 0),
(29283, 967, 92, 64, 20, 0),
(29284, 967, 86, 64, 20, 0),
(29285, 967, 88, 64, 20, 0),
(29286, 967, 90, 64, 20, 0),
(29287, 967, 92, 64, 20, 0),
(29288, 967, 86, 64, 20, 0),
(29289, 967, 88, 64, 20, 0),
(29290, 967, 92, 64, 20, 0),
(29291, 967, 90, 64, 20, 0),
(29294, 990, 134, 64, 20, 0),
(29295, 990, 141, 64, 20, 0),
(29296, 990, 147, 64, 20, 0),
(29297, 990, 154, 64, 20, 0),
(29298, 990, 134, 64, 20, 0),
(29299, 990, 141, 64, 20, 0),
(29300, 990, 147, 64, 20, 0),
(29301, 990, 154, 64, 20, 0),
(29302, 990, 134, 64, 20, 0),
(29303, 990, 141, 64, 20, 0),
(29304, 990, 147, 64, 20, 0),
(29305, 990, 154, 64, 20, 0),
(29306, 990, 141, 64, 20, 0),
(29307, 990, 134, 64, 20, 0),
(29308, 990, 147, 64, 20, 0),
(29309, 990, 154, 64, 20, 0),
(29456, 933, 115, 63, 48, 0),
(29457, 933, 115, 63, 48, 0),
(30362, 932, 108, 62, 38, 0),
(30363, 932, 108, 62, 38, 0),
(30364, 932, 108, 62, 48, 0),
(30365, 932, 109, 63, 20, 0),
(30366, 934, 109, 63, 20, 0),
(30368, 932, 109, 63, 25, 0),
(30369, 932, 109, 63, 25, 0),
(30370, 932, 109, 63, 25, 0),
(30371, 932, 109, 63, 25, 0),
(30372, 934, 109, 63, 25, 0),
(30373, 934, 109, 63, 25, 0),
(30374, 934, 109, 63, 25, 0),
(30375, 934, 109, 63, 25, 0),
(30377, 932, 109, 63, 20, 0),
(30378, 934, 109, 63, 20, 0),
(30379, 932, 114, 62, 38, 0),
(30380, 932, 114, 62, 25, 0),
(30381, 932, 114, 62, 25, 0),
(30382, 932, 114, 62, 20, 0),
(30383, 934, 108, 62, 25, 0),
(30384, 934, 108, 62, 20, 0),
(30386, 934, 108, 62, 25, 0),
(30394, 934, 114, 62, 96, 0),
(30395, 934, 114, 62, 96, 0),
(30396, 934, 114, 62, 96, 0),
(30397, 934, 108, 62, 45, 0),
(30521, 932, 108, 62, 25, 0),
(30522, 934, 114, 62, 96, 0),
(30830, 1011, 127, 64, 96, 0),
(30832, 1011, 127, 64, 48, 0),
(30834, 1011, 127, 64, 20, 0),
(30835, 1011, 123, 63, 38, 0),
(30836, 1011, 123, 63, 38, 0),
(30841, 1011, 123, 63, 20, 0),
(30859, 934, 109, 63, 45, 0),
(30860, 932, 109, 63, 20, 0),
(30922, 932, 114, 62, 38, 0),
(30933, 932, 109, 63, 38, 0),
(30940, 932, 114, 62, 20, 0),
(30948, 932, 109, 63, 38, 0),
(30958, 932, 114, 62, 25, 0),
(30961, 932, 114, 62, 38, 0),
(31002, 932, 109, 63, 48, 0),
(31009, 932, 109, 63, 96, 0),
(31010, 932, 109, 63, 96, 0),
(31013, 932, 109, 63, 48, 0),
(32485, 1012, 134, 64, 20, 0),
(32486, 1012, 134, 64, 20, 0),
(32487, 1012, 134, 64, 20, 0),
(32488, 1012, 134, 64, 20, 0),
(32489, 1012, 134, 64, 20, 0),
(32490, 1012, 134, 64, 20, 0),
(32491, 1012, 134, 64, 20, 0),
(32492, 1012, 134, 64, 20, 0),
(32493, 1012, 134, 64, 20, 0),
(32538, 1031, 123, 63, 20, 0),
(32539, 1031, 123, 63, 20, 0),
(32645, 1038, 127, 64, 45, 0),
(32647, 1038, 127, 64, 20, 0),
(32648, 1038, 127, 64, 25, 0),
(32650, 1038, 123, 63, 45, 0),
(32651, 1038, 127, 64, 48, 0),
(32652, 1038, 123, 63, 48, 0),
(32653, 1038, 123, 63, 20, 0),
(32654, 1038, 123, 63, 20, 0),
(32694, 1015, 100, 62, 20, 0),
(32695, 1015, 110, 63, 20, 0),
(32770, 1031, 127, 64, 20, 0),
(32771, 1031, 127, 64, 20, 0),
(32863, 1015, 70, 63, 20, 0),
(32864, 1015, 115, 64, 20, 0),
(32869, 1015, 114, 62, 38, 0),
(32870, 1015, 114, 62, 38, 0),
(32871, 1015, 114, 62, 38, 0),
(32872, 1015, 114, 62, 45, 0),
(34665, 1077, 125, 63, 48, 0),
(34666, 1077, 125, 63, 48, 0),
(34667, 1077, 125, 63, 48, 0),
(34670, 1077, 125, 63, 48, 0),
(34671, 1077, 125, 63, 48, 0),
(34672, 1077, 125, 63, 48, 0),
(34673, 1077, 125, 63, 96, 0),
(34674, 1077, 125, 63, 45, 0),
(34675, 1077, 134, 64, 48, 0),
(34676, 1077, 134, 64, 48, 0),
(34677, 1077, 134, 64, 20, 0),
(34678, 1077, 134, 64, 20, 0),
(34679, 1077, 134, 64, 20, 0),
(34680, 1077, 134, 64, 20, 0),
(35328, 989, 115, 63, 25, 36),
(35329, 942, 115, 63, 38, 42),
(35330, 935, 115, 63, 38, 42),
(35331, 1011, 115, 63, 25, 36),
(35332, 947, 115, 63, 38, 42),
(35333, 935, 115, 63, 38, 42),
(35334, 989, 115, 63, 38, 42),
(35335, 1011, 115, 63, 25, 36),
(35336, 942, 115, 63, 25, 36),
(35337, 947, 115, 63, 38, 42),
(35338, 989, 115, 63, 25, 36),
(35339, 947, 115, 63, 38, 42),
(35340, 1011, 115, 63, 38, 42),
(35341, 935, 115, 63, 25, 36),
(35342, 942, 115, 63, 38, 42),
(35343, 947, 115, 63, 25, 36),
(35344, 1011, 115, 63, 38, 42),
(35345, 935, 115, 63, 25, 36),
(35346, 989, 115, 63, 38, 42),
(35347, 942, 115, 63, 38, 42),
(35356, 989, 115, 63, 25, 36),
(35357, 1011, 115, 63, 38, 42),
(35358, 942, 115, 63, 38, 42),
(35359, 935, 115, 63, 25, 36),
(35360, 947, 115, 63, 38, 42),
(35361, 1011, 115, 63, 25, 36),
(35362, 935, 115, 63, 38, 42),
(35363, 989, 115, 63, 38, 42),
(35364, 947, 115, 63, 25, 36),
(35365, 942, 115, 63, 38, 42),
(35366, 947, 115, 63, 25, 36),
(35367, 942, 115, 63, 38, 42),
(35368, 935, 115, 63, 38, 42),
(35369, 989, 115, 63, 25, 36),
(35370, 1011, 115, 63, 38, 42),
(35371, 947, 115, 63, 25, 36),
(35372, 989, 115, 63, 38, 42),
(35373, 1011, 115, 63, 38, 42),
(35374, 942, 115, 63, 25, 36),
(35375, 935, 115, 63, 38, 42),
(35376, 989, 115, 63, 38, 42),
(35377, 947, 115, 63, 25, 36),
(35378, 1011, 115, 63, 38, 42),
(35379, 942, 115, 63, 38, 42),
(35380, 935, 115, 63, 25, 36),
(35381, 935, 115, 63, 38, 42),
(35382, 1011, 115, 63, 25, 36),
(35383, 947, 115, 63, 38, 42),
(35384, 989, 115, 63, 38, 42),
(35385, 942, 115, 63, 25, 36),
(35386, 947, 115, 63, 38, 42),
(35387, 942, 115, 63, 25, 36),
(35388, 935, 115, 63, 38, 42),
(35389, 1011, 115, 63, 38, 42),
(35390, 989, 115, 63, 25, 36),
(35391, 1011, 115, 63, 38, 42),
(35392, 947, 115, 63, 25, 36),
(35393, 989, 115, 63, 38, 42),
(35394, 942, 115, 63, 38, 42),
(35395, 935, 115, 63, 25, 36),
(35402, 989, 115, 63, 38, 42),
(35403, 942, 115, 63, 25, 36),
(35404, 935, 115, 63, 38, 42),
(35405, 1011, 115, 63, 38, 42),
(35406, 947, 115, 63, 25, 36),
(35407, 935, 115, 63, 38, 42),
(35408, 942, 115, 63, 25, 36),
(35409, 947, 115, 63, 38, 42),
(35410, 989, 115, 63, 38, 42),
(35411, 1011, 115, 63, 25, 36),
(35412, 1011, 115, 63, 38, 42),
(35413, 947, 115, 63, 25, 36),
(35414, 989, 115, 63, 38, 42),
(35415, 942, 115, 63, 38, 42),
(35416, 935, 115, 63, 25, 36),
(35464, 946, 115, 63, 38, 42),
(35465, 946, 115, 63, 25, 36),
(35466, 946, 115, 63, 38, 42),
(35467, 946, 115, 63, 38, 42),
(35468, 946, 115, 63, 25, 36),
(35469, 946, 115, 63, 38, 42),
(35470, 946, 115, 63, 25, 36),
(35471, 946, 115, 63, 25, 36),
(35472, 946, 115, 63, 38, 42),
(35473, 946, 115, 63, 25, 36),
(35474, 946, 115, 63, 38, 42),
(35475, 946, 115, 63, 25, 36),
(35476, 946, 115, 63, 25, 36),
(35477, 946, 115, 63, 25, 36),
(35478, 946, 115, 63, 38, 42),
(38452, 1052, 166, 63, 48, 0),
(38453, 1037, 166, 63, 48, 0),
(38454, 1052, 166, 63, 48, 0),
(38455, 1037, 166, 63, 48, 0),
(38456, 1052, 166, 63, 45, 0),
(38457, 1037, 166, 63, 45, 0),
(38458, 1052, 166, 63, 48, 0),
(38459, 1037, 166, 63, 48, 0),
(38460, 1052, 166, 63, 45, 0),
(38461, 1052, 166, 63, 48, 0),
(38462, 1052, 166, 63, 48, 0),
(38463, 1037, 166, 63, 48, 0),
(38464, 1037, 166, 63, 45, 0),
(38465, 1037, 166, 63, 48, 0),
(44050, 1073, 200, 64, 96, 0),
(44051, 1073, 187, 63, 48, 0),
(44052, 1073, 187, 63, 48, 0),
(44053, 1073, 187, 63, 96, 0),
(44054, 1073, 166, 63, 38, 0),
(44055, 1073, 166, 63, 38, 0),
(44057, 1073, 166, 63, 38, 0),
(44058, 1073, 166, 63, 38, 0),
(44059, 1073, 166, 63, 38, 0),
(44060, 1073, 166, 63, 38, 0),
(44061, 1073, 166, 63, 38, 0),
(44062, 1073, 166, 63, 38, 0),
(44073, 1104, 200, 64, 20, 0),
(44074, 1105, 200, 64, 20, 0),
(44104, 1105, 187, 63, 25, 0),
(44106, 1105, 187, 63, 25, 0),
(44108, 1105, 187, 63, 45, 0),
(44109, 1105, 187, 63, 38, 0),
(44110, 1105, 187, 63, 38, 0),
(44111, 1105, 187, 63, 25, 0),
(44112, 1105, 187, 63, 25, 0),
(44116, 1104, 187, 63, 25, 0),
(44117, 1104, 174, 63, 38, 0),
(44118, 1104, 187, 63, 45, 0),
(44120, 1104, 187, 63, 25, 0),
(44121, 1104, 187, 63, 25, 0),
(44122, 1104, 187, 63, 38, 0),
(44123, 1104, 187, 63, 38, 0),
(44166, 1090, 187, 63, 48, 0),
(44167, 1090, 187, 63, 20, 0),
(44170, 1090, 187, 63, 38, 0),
(44171, 1090, 187, 63, 25, 36),
(44173, 1090, 200, 63, 48, 0),
(44174, 1090, 200, 63, 96, 0),
(44176, 1090, 200, 63, 25, 0),
(44179, 1090, 200, 63, 38, 0),
(44180, 1090, 200, 64, 38, 0),
(44181, 1090, 200, 64, 25, 0),
(44182, 1090, 200, 64, 25, 0),
(44183, 1090, 200, 64, 25, 0),
(44187, 1091, 187, 63, 48, 0),
(44188, 1091, 187, 63, 20, 0),
(44189, 1119, 187, 63, 25, 0),
(44190, 1119, 187, 63, 25, 0),
(44192, 1119, 200, 63, 48, 0),
(44193, 1119, 200, 63, 48, 0),
(44194, 1119, 200, 63, 38, 0),
(44195, 1119, 200, 63, 25, 0),
(44196, 1091, 187, 63, 25, 0),
(44197, 1091, 187, 63, 20, 0),
(44198, 1091, 200, 63, 38, 0),
(44199, 1091, 200, 63, 48, 0),
(44200, 1091, 200, 63, 20, 0),
(44201, 1091, 200, 63, 25, 0),
(44202, 1091, 200, 64, 25, 0),
(44203, 1091, 200, 64, 20, 0),
(44204, 1091, 200, 64, 25, 0),
(44205, 1091, 200, 64, 38, 0),
(44214, 1106, 187, 63, 45, 0),
(44216, 1106, 187, 63, 20, 0),
(44239, 1106, 187, 63, 38, 0),
(44240, 1106, 187, 63, 38, 0),
(44241, 1098, 187, 63, 48, 0),
(44242, 1098, 187, 63, 20, 0),
(44243, 1098, 187, 63, 25, 0),
(44244, 1106, 200, 63, 96, 0),
(44245, 1106, 200, 63, 45, 0),
(44247, 1106, 200, 63, 38, 0),
(44248, 1106, 200, 63, 38, 0),
(44249, 1098, 200, 63, 96, 0),
(44250, 1098, 200, 63, 48, 0),
(44256, 1098, 200, 63, 25, 0),
(44257, 1098, 200, 63, 25, 0),
(44258, 1098, 200, 63, 20, 0),
(44283, 1106, 200, 64, 20, 0),
(44295, 1106, 200, 64, 38, 0),
(44296, 1106, 200, 64, 38, 0),
(44297, 1106, 200, 64, 25, 0),
(44302, 1098, 200, 64, 25, 0),
(44303, 1098, 200, 64, 38, 0),
(44305, 1098, 200, 64, 38, 0),
(44306, 1098, 200, 64, 25, 0),
(50375, 1156, 251, 64, 20, 0),
(50376, 1156, 251, 64, 20, 0),
(50377, 1156, 251, 64, 20, 0),
(50378, 1156, 251, 64, 20, 0),
(50384, 1156, 259, 64, 20, 0),
(50386, 1156, 259, 64, 20, 0),
(50387, 1156, 259, 64, 20, 0),
(50388, 1156, 259, 64, 20, 0),
(50397, 1156, 268, 64, 20, 0),
(50398, 1156, 277, 64, 20, 0),
(50399, 1156, 268, 64, 20, 0),
(50400, 1156, 277, 64, 20, 0),
(50401, 1156, 268, 64, 20, 0),
(50402, 1156, 277, 64, 20, 0),
(50403, 1156, 268, 64, 20, 0),
(50404, 1156, 277, 64, 20, 0),
(52569, 1156, 251, 64, 20, 0),
(52570, 1156, 259, 64, 20, 0),
(52571, 1156, 268, 64, 20, 0),
(52572, 1156, 277, 64, 20, 0);

DELETE FROM `coa_zone_item_budget` WHERE `entry` IN (
    25536, 25537, 25538, 25823, 25824, 25825, 25826, 25827, 25828, 25835, 25836, 25838, 27749, 27750, 27751, 27752,
    29135, 29136, 29137, 29138, 29139, 29140, 29141, 29142, 29145, 29146, 29147, 29148, 29149, 29150, 29151, 29152,
    29153, 29155, 29156, 29165, 29166, 29167, 29168, 29169, 29170, 29171, 29172, 29173, 29174, 30362, 30363, 30364,
    30365, 30366, 30377, 30378, 30379, 30380, 30381, 30382, 30383, 30384, 30386, 30394, 30395, 30396, 30397, 30521,
    30522, 30922, 30933, 30940, 30948, 30958, 30961, 31002, 31009, 31010, 31013, 32538, 32539, 32645, 32647, 32648,
    32650, 32651, 32652, 32653, 32654, 32694, 32695, 32770, 32771, 32863, 32864, 32869, 32870, 32871, 32872, 34665,
    34666, 34667, 34670, 34671, 34672, 34673, 34674, 34675, 34676, 34677, 34678, 34679, 34680, 35332, 35337, 35339,
    35343, 35360, 35364, 35366, 35371, 35377, 35383, 35386, 35392, 35406, 35409, 35413, 35464, 35465, 35466, 35467,
    35468, 35469, 35470, 35471, 35472, 35473, 35474, 35475, 35476, 35477, 35478);

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 74, `stat_value1` = 12, `stat_value2` = 18,
    `stat_value3` = 25, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 2185062, `spellid_2` = 0,
    `spellid_3` = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 15040;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 15, `stat_value3`
    = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 15100;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 7, `stat_value3`
    = 8, `stat_value4` = 22, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 33.225, `dmg_max1` = 60.771,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 25536;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 28, `stat_value3`
    = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 126.242, `dmg_max1` = 177.225,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101696,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 25537;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 8, `stat_value3`
    = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 72.572, `dmg_max1` = 116.178,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 25538;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 8, `stat_value3` =
    23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 75.342, `dmg_max1` = 120.958, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 25823;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 10, `stat_value3`
    = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 25824;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 10, `stat_value3`
    = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 75.342, `dmg_max1` = 120.958,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 25825;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 10, `stat_value3`
    = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 25826;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 13, `stat_value3`
    = 24, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 125, `block` = 0, `spellid_1` = 8750002, `spellid_2` = 0,
    `spellid_3` = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 25827;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 19, `stat_value3`
    = 24, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 1591, `block` = 46, `spellid_1` = 8750003, `spellid_2` = 0,
    `spellid_3` = 0, `spellid_4` = 101648, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 25828;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 23, `stat_value2` = 9, `stat_value3`
    = 43, `stat_value4` = 11, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 49.087, `dmg_max1` = 68.936,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 23990, `spellid_3` = 0, `spellid_4` = 101696,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 25835;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 12, `stat_value3`
    = 12, `stat_value4` = 83, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 40.084, `dmg_max1` = 71.816,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 25836;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2886, `stat_value1` = 14, `stat_value2` = 13,
    `stat_value3` = 8, `stat_value4` = 21, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 335, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 25838;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 25, `stat_value3`
    = 12, `stat_value4` = 12, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 49.69, `dmg_max1` = 69.616,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101696,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 27749;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 13, `stat_value3`
    = 9, `stat_value4` = 21, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 90.678, `dmg_max1` = 127.036,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101696,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 27750;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 18, `stat_value3`
    = 12, `stat_value4` = 23, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 53.101, `dmg_max1` = 74.544,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101696,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 27751;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 12, `stat_value3`
    = 12, `stat_value4` = 12, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 90.643, `dmg_max1` = 126.986,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101696,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 27752;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 3, `stat_value3` =
    13, `stat_value4` = 5, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 72.724, `dmg_max1` = 135.177, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101645, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 29115;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 16, `stat_value3`
    = 7, `stat_value4` = 8, `stat_value5` = 33, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 294, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29116;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 12, `stat_value3`
    = 8, `stat_value4` = 9, `stat_value5` = 8, `stat_value6` = 28, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 262, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29117;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 9, `stat_value3`
    = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29119;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 25, `stat_value3`
    = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 75.185, `dmg_max1` = 106.015,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29121;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 207, `stat_value1` = 26, `stat_value2` = 20,
    `stat_value3` = 11, `stat_value4` = 30, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 277, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29122;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 10, `stat_value3`
    = 11, `stat_value4` = 7, `stat_value5` = 17, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29123;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 29, `stat_value3`
    = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 100.413, `dmg_max1` = 161.32,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29124;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 12, `stat_value3`
    = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 58.676, `dmg_max1` = 82.257,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29125;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 11, `stat_value3`
    = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29126;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 16, `stat_value3`
    = 13, `stat_value4` = 11, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 497, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29127;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 10, `stat_value3`
    = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29128;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2881, `stat_value1` = 13, `stat_value2` = 17,
    `stat_value3` = 7, `stat_value4` = 18, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 262, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29129;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 18, `stat_value3`
    = 12, `stat_value4` = 16, `stat_value5` = 8, `stat_value6` = 88, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 42.848, `dmg_max1` = 68.34,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101696,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29130;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 16, `stat_value3`
    = 8, `stat_value4` = 10, `stat_value5` = 28, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 294, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29131;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 0, `stat_value3`
    = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 35337, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29132;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 24, `stat_value3`
    = 17, `stat_value4` = 14, `stat_value5` = 88, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 42.848, `dmg_max1` = 68.34,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101696,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29133;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 12, `stat_value3`
    = 10, `stat_value4` = 9, `stat_value5` = 6, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 313, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29134;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 22, `stat_value2` = 14,
    `stat_value3` = 20, `stat_value4` = 31, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 416, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29135;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 22, `stat_value2` = 14,
    `stat_value3` = 20, `stat_value4` = 31, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 416, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29136;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 24, `stat_value3`
    = 9, `stat_value4` = 57, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 190.394, `dmg_max1` = 285.037,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101696,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29137;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 24, `stat_value3`
    = 9, `stat_value4` = 57, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 190.451, `dmg_max1` = 285.122,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101696,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29138;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 20, `stat_value3`
    = 17, `stat_value4` = 4, `stat_value5` = 13, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 162, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29139;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 9, `stat_value3`
    = 9, `stat_value4` = 8, `stat_value5` = 4, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 162, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29140;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2881, `stat_value1` = 12, `stat_value2` = 10,
    `stat_value3` = 7, `stat_value4` = 9, `stat_value5` = 16, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 294, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29141;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2881, `stat_value1` = 12, `stat_value2` = 10,
    `stat_value3` = 7, `stat_value4` = 9, `stat_value5` = 16, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 294, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29142;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 8, `stat_value3` =
    6, `stat_value4` = 12, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` =
    101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29145;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 8, `stat_value3` =
    6, `stat_value4` = 12, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` =
    101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29146;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 9, `stat_value3`
    = 8, `stat_value4` = 29, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29147;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 9, `stat_value3`
    = 8, `stat_value4` = 29, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29148;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 5, `stat_value3`
    = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 52.353, `dmg_max1` = 97.939,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101645,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29149;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 5, `stat_value3` =
    11, `stat_value4` = 10, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 56.349, `dmg_max1` = 79.551,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29150;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 7, `stat_value3` =
    13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 98.776, `dmg_max1` = 184.724, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101645, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 29151;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 7, `stat_value3` =
    13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 98.74, `dmg_max1` = 184.657, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101645, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 29152;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 8, `stat_value3` =
    10, `stat_value4` = 12, `stat_value5` = 102, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 37.872, `dmg_max1` = 70.428,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29153;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 7, `stat_value3` =
    10, `stat_value4` = 12, `stat_value5` = 102, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 37.872, `dmg_max1` = 70.428,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29155;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 10, `stat_value3`
    = 9, `stat_value4` = 8, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 108, `block` = 0, `dmg_min1` = 61.949, `dmg_max1` = 99.118,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29156;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 10, `stat_value3`
    = 9, `stat_value4` = 8, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 61, `block` = 0, `dmg_min1` = 61.949, `dmg_max1` = 99.118,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29165;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 9, `stat_value3`
    = 44, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 145.834, `dmg_max1` = 218.326,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101696,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29166;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 9, `stat_value3`
    = 44, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 145.834, `dmg_max1` = 218.326,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101696,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29167;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 12, `stat_value3`
    = 8, `stat_value4` = 14, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29168;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 12, `stat_value3`
    = 8, `stat_value4` = 14, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29169;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 17, `stat_value3`
    = 9, `stat_value4` = 16, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101648, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29170;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 22, `stat_value3`
    = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 402, `block` = 0, `dmg_min1` = 198.074, `dmg_max1` = 277.499,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101696,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29171;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 12, `stat_value3`
    = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29172;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 17, `stat_value3`
    = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29173;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 207, `stat_value1` = 12, `stat_value2` = 16,
    `stat_value3` = 10, `stat_value4` = 19, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 212, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29174;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 19, `stat_value3`
    = 7, `stat_value4` = 9, `stat_value5` = 114, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 39.982, `dmg_max1` = 73.41,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29175;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 2926, `stat_value1` = 10, `stat_value2` = 18,
    `stat_value3` = 12, `stat_value4` = 23, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 2068, `block` = 60, `spellid_1` = 0, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101648, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29176;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 12, `stat_value3`
    = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29177;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 0, `stat_value3`
    = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 35337, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29179;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 8, `stat_value3`
    = 10, `stat_value4` = 29, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 222, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29180;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 10, `stat_value3`
    = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29181;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 12, `stat_value3`
    = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 75.225, `dmg_max1` = 105.975,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 35353, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29182;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 14, `stat_value3`
    = 9, `stat_value4` = 20, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 145, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29183;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 25182, `stat_value1` = 23, `stat_value2` = 10,
    `stat_value3` = 9, `stat_value4` = 7, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 436, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29184;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 11, `stat_value3`
    = 4, `stat_value4` = 5, `stat_value5` = 82, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 28.699, `dmg_max1` = 52.526,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29185;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 8, `stat_value3`
    = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 195, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29276;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 9, `stat_value3`
    = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 195, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29277;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 9, `stat_value3`
    = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 195, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29278;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 11, `stat_value3`
    = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 195, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29279;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 10, `stat_value3`
    = 8, `stat_value4` = 20, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29280;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 12, `stat_value3`
    = 9, `stat_value4` = 22, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29281;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 12, `stat_value3`
    = 9, `stat_value4` = 23, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29282;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 15, `stat_value3`
    = 9, `stat_value4` = 22, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29283;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 11, `stat_value3`
    = 8, `stat_value4` = 13, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29284;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 12, `stat_value3`
    = 9, `stat_value4` = 14, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29285;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 13, `stat_value3`
    = 9, `stat_value4` = 15, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29286;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 13, `stat_value3`
    = 9, `stat_value4` = 16, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29287;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 11, `stat_value3`
    = 8, `stat_value4` = 13, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29288;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 12, `stat_value3`
    = 9, `stat_value4` = 14, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29289;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 13, `stat_value3`
    = 9, `stat_value4` = 16, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29290;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 13, `stat_value3`
    = 9, `stat_value4` = 15, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29291;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 13, `stat_value3`
    = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29294;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 13, `stat_value3`
    = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29295;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 13, `stat_value3`
    = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 2185053, `spellid_2` = 0,
    `spellid_3` = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29296;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 72, `stat_value1` = 18, `stat_value2` = 13,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 2185053, `spellid_2` = 0,
    `spellid_3` = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29297;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 19, `stat_value3`
    = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29298;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 19, `stat_value3`
    = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29299;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 19, `stat_value3`
    = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 2185056, `spellid_2` = 0,
    `spellid_3` = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29300;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 68, `stat_value1` = 12, `stat_value2` = 18,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 2185056, `spellid_2` = 0,
    `spellid_3` = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29301;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 11, `stat_value3`
    = 11, `stat_value4` = 15, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29302;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 11, `stat_value3`
    = 10, `stat_value4` = 15, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29303;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 11, `stat_value3`
    = 11, `stat_value4` = 15, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 2185058, `spellid_2` = 0,
    `spellid_3` = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29304;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 207, `stat_value1` = 12, `stat_value2` = 10,
    `stat_value3` = 10, `stat_value4` = 14, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 2185058, `spellid_2` = 0,
    `spellid_3` = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29305;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 11, `stat_value3`
    = 8, `stat_value4` = 18, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29306;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 11, `stat_value3`
    = 8, `stat_value4` = 17, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29307;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 11, `stat_value3`
    = 9, `stat_value4` = 18, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 2185060, `spellid_2` = 0,
    `spellid_3` = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29308;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 207, `stat_value1` = 12, `stat_value2` = 10,
    `stat_value3` = 8, `stat_value4` = 17, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 2185060, `spellid_2` = 0,
    `spellid_3` = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29309;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 8, `stat_value3`
    = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 75.342, `dmg_max1` = 120.958,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 29456;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 8, `stat_value3` =
    83, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 26.446, `dmg_max1` = 48.485, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 29457;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 14, `stat_value3`
    = 10, `stat_value4` = 28, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 204, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30362;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 14, `stat_value3`
    = 10, `stat_value4` = 16, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 292, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30363;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 6, `stat_value3` =
    4, `stat_value4` = 12, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 59.529, `dmg_max1` = 95.498, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 30364;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 9, `stat_value3`
    = 6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30365;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 6, `stat_value3` =
    17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` =
    101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30366;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 12, `stat_value3`
    = 12, `stat_value4` = 16, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 181, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30368;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 11, `stat_value3`
    = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30369;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 12, `stat_value3`
    = 12, `stat_value4` = 28, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 248, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30370;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 18, `stat_value3`
    = 14, `stat_value4` = 16, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 281, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30371;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 12, `stat_value3`
    = 12, `stat_value4` = 28, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30372;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 12, `stat_value3`
    = 12, `stat_value4` = 16, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30373;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 15, `stat_value3`
    = 9, `stat_value4` = 23, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 271, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30374;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 14, `stat_value3`
    = 18, `stat_value4` = 8, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 313, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30375;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6, `stat_value3` =
    17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` =
    101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30377;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 9, `stat_value3`
    = 18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30378;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 12, `stat_value3`
    = 18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30379;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 9, `stat_value3`
    = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30380;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 9, `stat_value3`
    = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 277, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30381;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 6, `stat_value3` =
    12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 83, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` =
    101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30382;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 8, `stat_value3` =
    17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 110, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` =
    101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30383;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 10, `stat_value3`
    = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30384;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6, `stat_value3` =
    22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` =
    101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30386;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 11, `stat_value3`
    = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 113.168, `dmg_max1` = 158.868,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101696,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30394;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 8, `stat_value3`
    = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 90.46, `dmg_max1` = 127.254,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101696,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30395;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 11, `stat_value3`
    = 40, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 44.858, `dmg_max1` = 62.842,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101696,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30396;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 4, `stat_value2` = 3, `stat_value3` =
    14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 53.199, `dmg_max1` = 99.749, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101645, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 30397;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 10, `stat_value3`
    = 6, `stat_value4` = 12, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 148, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30521;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 15, `stat_value3`
    = 14, `stat_value4` = 41, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 53.194, `dmg_max1` = 81.819,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101696,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30522;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 31, `stat_value3`
    = 21, `stat_value4` = 11, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 198.143, `dmg_max1` = 277.288,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101696,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30830;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 8, `stat_value3` =
    14, `stat_value4` = 108, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 56.332, `dmg_max1` = 104.804,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30832;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 11, `stat_value3`
    = 10, `stat_value4` = 18, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30834;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 12, `stat_value3`
    = 18, `stat_value4` = 38, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 390, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30835;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 18, `stat_value3`
    = 8, `stat_value4` = 24, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 230, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30836;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 0, `stat_value3`
    = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 37877, `spellid_3`
    = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30841;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 3, `stat_value3` =
    10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 52.483, `dmg_max1` = 97.809, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101645, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 30859;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 6, `stat_value3` =
    29, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` =
    101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30860;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 7, `stat_value3` =
    11, `stat_value4` = 23, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30922;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 11, `stat_value3`
    = 7, `stat_value4` = 54, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 335, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30933;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 20, `stat_value3`
    = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30940;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 7, `stat_value3`
    = 4, `stat_value4` = 54, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 345, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30948;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6, `stat_value3` =
    18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 201, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` =
    101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30958;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 14, `stat_value3`
    = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 303, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 30961;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 6, `stat_value3`
    = 6, `stat_value4` = 59, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 41.065, `dmg_max1` = 76.26,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 31002;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 55, `stat_value2` = 14, `stat_value3`
    = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 59.77, `dmg_max1` = 83.91, `dmg_min2`
    = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101696, `spellid_5` =
    0, `spelltrigger_4` = 1
WHERE `entry` = 31009;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 31, `stat_value2` = 13, `stat_value3`
    = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 134.658, `dmg_max1` = 189.039,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101696,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 31010;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 6, `stat_value3`
    = 5, `stat_value4` = 63, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 24.684, `dmg_max1` = 45.839,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 31013;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0, `stat_value3` =
    0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 823936, `spellid_2` = 0, `spellid_3` = 0, `spellid_4`
    = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32485;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0, `stat_value3` =
    0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 823931, `spellid_2` = 0, `spellid_3` = 0, `spellid_4`
    = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32486;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0, `stat_value3` =
    0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 823935, `spellid_2` = 0, `spellid_3` = 0, `spellid_4`
    = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32487;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0, `stat_value3` =
    0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 823932, `spellid_2` = 0, `spellid_3` = 0, `spellid_4`
    = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32488;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0, `stat_value3` =
    0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 823938, `spellid_2` = 0, `spellid_3` = 0, `spellid_4`
    = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32489;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0, `stat_value3` =
    0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 823930, `spellid_2` = 0, `spellid_3` = 0, `spellid_4`
    = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32490;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0, `stat_value3` =
    0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 823937, `spellid_2` = 0, `spellid_3` = 0, `spellid_4`
    = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32491;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0, `stat_value3` =
    0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 823933, `spellid_2` = 0, `spellid_3` = 0, `spellid_4`
    = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32492;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0, `stat_value3` =
    0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 823934, `spellid_2` = 0, `spellid_3` = 0, `spellid_4`
    = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32493;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 11, `stat_value3`
    = 6, `stat_value4` = 14, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 125, `block` = 0, `spellid_1` = 0, `spellid_2` = 12438,
    `spellid_3` = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32538;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 9, `stat_value3` =
    7, `stat_value4` = 14, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 125, `block` = 0, `spellid_1` = 0, `spellid_2` = 12438, `spellid_3` = 0, `spellid_4`
    = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32539;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 9, `stat_value3` =
    14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 98.712, `dmg_max1` = 184.525, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101645, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 32645;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 1563, `stat_value1` = 12, `stat_value2` = 10,
    `stat_value3` = 24, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 260, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32647;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 69, `stat_value1` = 18, `stat_value2` = 17,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 445, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32648;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 7, `stat_value3` =
    7, `stat_value4` = 7, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 60.535, `dmg_max1` = 112.879, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101645, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 32650;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 10, `stat_value3`
    = 5, `stat_value4` = 20, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101648, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32651;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 3017, `stat_value1` = 24, `stat_value2` = 14,
    `stat_value3` = 32, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 1591, `block` = 46, `spellid_1` = 0, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101648, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32652;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6, `stat_value3` =
    7, `stat_value4` = 16, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 125, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` =
    101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32653;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0, `stat_value3` =
    0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 40724, `spellid_2` = 40723, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32654;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0, `stat_value3` =
    0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 40811, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` =
    101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32694;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0, `stat_value3` =
    0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 40815, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` =
    101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32695;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 0, `stat_value3`
    = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 41260, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32770;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 0, `stat_value3`
    = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 41262, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32771;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0, `stat_value3` =
    0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 48776, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` =
    101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32863;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 28, `stat_value2` = 0, `stat_value3`
    = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 40815, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32864;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 75, `stat_value1` = 15, `stat_value2` = 12,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32869;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 1583, `stat_value1` = 12, `stat_value2` = 16,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 258, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32870;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 73, `stat_value1` = 15, `stat_value2` = 12,
    `stat_value3` = 34, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 303, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32871;

UPDATE `item_template`
SET `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 206, `stat_value1` = 5, `stat_value2` = 7, `stat_value3`
    = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 46.306, `dmg_max1` = 86.12,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101645,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 32872;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 5, `stat_value3` =
    6, `stat_value4` = 13, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 56.533, `dmg_max1` = 79.367, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 34665;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 5, `stat_value3` =
    6, `stat_value4` = 13, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 75.279, `dmg_max1` = 121.021, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 34666;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 5, `stat_value3`
    = 6, `stat_value4` = 63, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 36.325, `dmg_max1` = 67.462,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 34667;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 4, `stat_value3` =
    15, `stat_value4` = 63, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 36.031, `dmg_max1` = 66.917,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 34670;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 8, `stat_value3` =
    4, `stat_value4` = 6, `stat_value5` = 61, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 36.031, `dmg_max1` = 66.917, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 34671;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 5, `stat_value3`
    = 3, `stat_value4` = 6, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 46.326, `dmg_max1` = 74.474,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 34672;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 13, `stat_value3`
    = 15, `stat_value4` = 7, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 145.665, `dmg_max1` = 218.495,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101696,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 34673;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 6, `stat_value3` =
    3, `stat_value4` = 10, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 72.541, `dmg_max1` = 135.166, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101645, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 34674;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 9, `stat_value3`
    = 7, `stat_value4` = 13, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 2068, `block` = 60, `spellid_1` = 0, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101648, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 34675;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 9, `stat_value3`
    = 7, `stat_value4` = 34, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 2068, `block` = 60, `spellid_1` = 0, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101648, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 34676;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 7, `stat_value3`
    = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 45484, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 34677;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 9, `stat_value3`
    = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 45481, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 34678;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 9, `stat_value3`
    = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 45482, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 34679;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 24, `stat_value2` = 5, `stat_value3`
    = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 45483, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 34680;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 12, `stat_value3`
    = 0, `stat_value4` = 15, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 15, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 200, `block` = 0, `spellid_1` = 33063, `spellid_2` = 0,
    `spellid_3` = 0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35328;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 28, `stat_value2` = 8,
    `stat_value3` = 0, `stat_value4` = 17, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 19, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 212, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35329;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 28, `stat_value2` = 13, `stat_value3`
    = 0, `stat_value4` = 22, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 19, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 230, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35330;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 11, `stat_value2` = 8,
    `stat_value3` = 0, `stat_value4` = 3, `stat_value5` = 15, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 15, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 197, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35331;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 28, `stat_value2` = 8,
    `stat_value3` = 0, `stat_value4` = 17, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 19, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 262, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35332;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 22, `stat_value2` = 15,
    `stat_value3` = 0, `stat_value4` = 10, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 19, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 212, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35333;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 24, `stat_value2` = 16, `stat_value3`
    = 0, `stat_value4` = 21, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 19, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 230, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35334;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 8, `stat_value3`
    = 0, `stat_value4` = 14, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 15, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 200, `block` = 0, `spellid_1` = 23044, `spellid_2` = 0,
    `spellid_3` = 0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35335;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 17, `stat_value2` = 11,
    `stat_value3` = 0, `stat_value4` = 8, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 15, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 197, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35336;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 22, `stat_value2` = 14,
    `stat_value3` = 0, `stat_value4` = 15, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 19, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 262, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35337;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 8, `stat_value3`
    = 0, `stat_value4` = 14, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 15, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 200, `block` = 0, `spellid_1` = 44297, `spellid_2` = 0,
    `spellid_3` = 0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35338;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 26, `stat_value2` = 11,
    `stat_value3` = 0, `stat_value4` = 10, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 19, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 212, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35339;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 26, `stat_value2` = 13, `stat_value3`
    = 0, `stat_value4` = 21, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 19, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 230, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35340;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 19, `stat_value2` = 10,
    `stat_value3` = 0, `stat_value4` = 8, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 15, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 197, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35341;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 26, `stat_value2` = 9,
    `stat_value3` = 0, `stat_value4` = 15, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 19, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 262, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35342;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 12, `stat_value2` = 9,
    `stat_value3` = 0, `stat_value4` = 4, `stat_value5` = 14, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 15, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 197, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35343;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 22, `stat_value2` = 9,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 13, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 19, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 212, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35344;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 7, `stat_value3`
    = 10, `stat_value4` = 0, `stat_value5` = 11, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 15, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 200, `block` = 0, `spellid_1` = 44301, `spellid_2` = 0,
    `spellid_3` = 0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35345;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 24, `stat_value2` = 9,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 13, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 19, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 262, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35346;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 24, `stat_value2` = 13, `stat_value3`
    = 13, `stat_value4` = 0, `stat_value5` = 19, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 19, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 230, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35347;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 7, `stat_value3`
    = 7, `stat_value4` = 8, `stat_value5` = 0, `stat_value6` = 12, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 14, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 211, `block` = 0, `spellid_1` = 0, `spellid_2` = 61252,
    `spellid_3` = 0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35356;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 12, `stat_value2` = 10,
    `stat_value3` = 9, `stat_value4` = 11, `stat_value5` = 0, `stat_value6` = 10, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 18, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 272, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35357;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 10, `stat_value3`
    = 13, `stat_value4` = 11, `stat_value5` = 0, `stat_value6` = 17, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 18, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 294, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35358;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 14, `stat_value2` = 7,
    `stat_value3` = 8, `stat_value4` = 8, `stat_value5` = 0, `stat_value6` = 6, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 14, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35359;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 18, `stat_value2` = 8,
    `stat_value3` = 10, `stat_value4` = 9, `stat_value5` = 0, `stat_value6` = 11, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 21, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 335, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35360;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 12, `stat_value3`
    = 0, `stat_value4` = 4, `stat_value5` = 17, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 14, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 211, `block` = 0, `spellid_1` = 0, `spellid_2` = 33830,
    `spellid_3` = 0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35361;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 17, `stat_value2` = 10,
    `stat_value3` = 0, `stat_value4` = 7, `stat_value5` = 15, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 18, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 272, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35362;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 16, `stat_value3`
    = 0, `stat_value4` = 9, `stat_value5` = 22, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 18, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 294, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35363;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 19, `stat_value2` = 9,
    `stat_value3` = 0, `stat_value4` = 3, `stat_value5` = 9, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 14, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35364;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 19, `stat_value2` = 10,
    `stat_value3` = 0, `stat_value4` = 5, `stat_value5` = 14, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 21, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 335, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35365;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 12, `stat_value3`
    = 0, `stat_value4` = 6, `stat_value5` = 12, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 14, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 211, `block` = 0, `spellid_1` = 0, `spellid_2` = 8710006,
    `spellid_3` = 0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35366;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 21, `stat_value2` = 11,
    `stat_value3` = 0, `stat_value4` = 6, `stat_value5` = 11, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 18, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 272, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35367;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 24, `stat_value2` = 16, `stat_value3`
    = 8, `stat_value4` = 0, `stat_value5` = 16, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 18, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 294, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35368;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 17, `stat_value2` = 7,
    `stat_value3` = 6, `stat_value4` = 0, `stat_value5` = 12, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 14, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35369;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 24, `stat_value2` = 11,
    `stat_value3` = 0, `stat_value4` = 6, `stat_value5` = 7, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 18, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 335, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35370;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 8, `stat_value3`
    = 0, `stat_value4` = 5, `stat_value5` = 20, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 14, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 211, `block` = 0, `spellid_1` = 0, `spellid_2` = 33830,
    `spellid_3` = 0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35371;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 12, `stat_value2` = 10,
    `stat_value3` = 0, `stat_value4` = 5, `stat_value5` = 21, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 18, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 272, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35372;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 13, `stat_value3`
    = 0, `stat_value4` = 9, `stat_value5` = 25, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 18, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 294, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35373;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 19, `stat_value2` = 9,
    `stat_value3` = 0, `stat_value4` = 3, `stat_value5` = 9, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 14, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35374;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 19, `stat_value2` = 10,
    `stat_value3` = 0, `stat_value4` = 5, `stat_value5` = 14, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 21, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 335, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35375;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 24, `stat_value2` = 11,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 9, `stat_value6` = 7, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 21, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 390, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35376;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 12, `stat_value3`
    = 6, `stat_value4` = 0, `stat_value5` = 3, `stat_value6` = 11, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 12, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 248, `block` = 0, `spellid_1` = 0, `spellid_2` = 28539,
    `spellid_3` = 0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35377;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 17, `stat_value2` = 11,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 8, `stat_value6` = 16, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 16, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 319, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35378;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 24, `stat_value2` = 16, `stat_value3`
    = 8, `stat_value4` = 0, `stat_value5` = 5, `stat_value6` = 16, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 16, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 345, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35379;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 17, `stat_value2` = 8,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 2, `stat_value6` = 12, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 12, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 294, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35380;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 24, `stat_value2` = 25,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 7, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 21, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 390, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35381;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 24, `stat_value3`
    = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 12, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 248, `block` = 0, `spellid_1` = 33020, `spellid_2` = 0,
    `spellid_3` = 0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35382;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 17, `stat_value2` = 23,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 16, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 319, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35383;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 24, `stat_value2` = 25, `stat_value3`
    = 16, `stat_value4` = 0, `stat_value5` = 13, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 16, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 345, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35384;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 19, `stat_value2` = 15,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 4, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 12, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 294, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35385;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 24, `stat_value2` = 8,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 5, `stat_value6` = 11, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 21, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 390, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35386;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 7, `stat_value3`
    = 8, `stat_value4` = 0, `stat_value5` = 14, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 12, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 248, `block` = 0, `spellid_1` = 32973, `spellid_2` = 0,
    `spellid_3` = 0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35387;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 21, `stat_value2` = 9,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 13, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 16, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 319, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35388;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 24, `stat_value2` = 10, `stat_value3`
    = 13, `stat_value4` = 0, `stat_value5` = 5, `stat_value6` = 21, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 16, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 345, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35389;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 19, `stat_value2` = 7,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 4, `stat_value6` = 10, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 12, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 294, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35390;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 19, `stat_value2` = 13,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 5, `stat_value6` = 11, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 21, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 390, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35391;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 10, `stat_value3`
    = 8, `stat_value4` = 0, `stat_value5` = 14, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 12, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 248, `block` = 0, `spellid_1` = 32973, `spellid_2` = 0,
    `spellid_3` = 0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35392;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 19, `stat_value2` = 12,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 13, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 16, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 319, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35393;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 14, `stat_value3`
    = 13, `stat_value4` = 0, `stat_value5` = 5, `stat_value6` = 21, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 16, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 345, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35394;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 16, `stat_value2` = 10,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 4, `stat_value6` = 10, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 12, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 294, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35395;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 21, `stat_value2` = 14,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 5, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 15, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 497, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35402;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 11, `stat_value3`
    = 11, `stat_value4` = 0, `stat_value5` = 12, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 11, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 313, `block` = 0, `spellid_1` = 0, `spellid_2` = 38522,
    `spellid_3` = 0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35403;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 19, `stat_value2` = 13,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 11, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 15, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 404, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35404;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 15, `stat_value3`
    = 14, `stat_value4` = 0, `stat_value5` = 16, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 15, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 436, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35405;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 17, `stat_value2` = 11,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 7, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 11, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 374, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35406;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 26, `stat_value2` = 7,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 15, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 497, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35407;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 12, `stat_value3`
    = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 11, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 313, `block` = 0, `spellid_1` = 22778, `spellid_2` = 0,
    `spellid_3` = 0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35408;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 19, `stat_value2` = 11,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 15, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 404, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35409;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 26, `stat_value2` = 16, `stat_value3`
    = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 15, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 436, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35410;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 20, `stat_value2` = 8,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 11, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 374, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35411;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 24, `stat_value2` = 7,
    `stat_value3` = 7, `stat_value4` = 15, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 15, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 497, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35412;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 7, `stat_value3`
    = 7, `stat_value4` = 16, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 11, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 313, `block` = 0, `spellid_1` = 0, `spellid_2` = 44300,
    `spellid_3` = 0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35413;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 17, `stat_value2` = 9,
    `stat_value3` = 7, `stat_value4` = 16, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 15, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 404, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35414;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 24, `stat_value2` = 9, `stat_value3`
    = 9, `stat_value4` = 21, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 15, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 436, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35415;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 19, `stat_value2` = 4,
    `stat_value3` = 5, `stat_value4` = 14, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 11, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 374, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35416;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 28, `stat_value2` = 8,
    `stat_value3` = 0, `stat_value4` = 17, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 19, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 262, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35464;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 12, `stat_value2` = 9,
    `stat_value3` = 0, `stat_value4` = 4, `stat_value5` = 14, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 15, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 197, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35465;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 26, `stat_value2` = 11,
    `stat_value3` = 0, `stat_value4` = 10, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 19, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 212, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35466;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 22, `stat_value2` = 14,
    `stat_value3` = 0, `stat_value4` = 15, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 19, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 262, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35467;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 12, `stat_value3`
    = 0, `stat_value4` = 6, `stat_value5` = 12, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 14, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 211, `block` = 0, `spellid_1` = 0, `spellid_2` = 8710007,
    `spellid_3` = 0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35468;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 18, `stat_value2` = 8,
    `stat_value3` = 10, `stat_value4` = 9, `stat_value5` = 0, `stat_value6` = 11, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 21, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 335, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35469;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 19, `stat_value2` = 9,
    `stat_value3` = 0, `stat_value4` = 3, `stat_value5` = 9, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 14, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35470;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 8, `stat_value3`
    = 0, `stat_value4` = 5, `stat_value5` = 20, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 14, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 211, `block` = 0, `spellid_1` = 0, `spellid_2` = 33830,
    `spellid_3` = 0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35471;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 24, `stat_value2` = 8,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 5, `stat_value6` = 11, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 21, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 390, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35472;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 10, `stat_value3`
    = 8, `stat_value4` = 0, `stat_value5` = 14, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 12, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 248, `block` = 0, `spellid_1` = 32973, `spellid_2` = 0,
    `spellid_3` = 0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35473;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 17, `stat_value2` = 23,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 16, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 319, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35474;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 12, `stat_value3`
    = 6, `stat_value4` = 0, `stat_value5` = 3, `stat_value6` = 11, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 12, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 248, `block` = 0, `spellid_1` = 0, `spellid_2` = 28539,
    `spellid_3` = 0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35475;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 17, `stat_value2` = 11,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 7, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 11, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 374, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35476;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 7, `stat_value3`
    = 7, `stat_value4` = 16, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 11, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 313, `block` = 0, `spellid_1` = 0, `spellid_2` = 8710008,
    `spellid_3` = 0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 35477;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2867, `stat_value1` = 19, `stat_value2` = 11,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 15, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 404, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101742, `spellid_5` = 101638, `spelltrigger_5` = 1
WHERE `entry` = 35478;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 10, `stat_value3`
    = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 1591, `block` = 46, `spellid_1` = 0, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101648, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 38452;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 10, `stat_value3`
    = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 1591, `block` = 46, `spellid_1` = 0, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101648, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 38453;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 8, `stat_value3`
    = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 42.052, `dmg_max1` = 78.758,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 38454;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 8, `stat_value3`
    = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 42.052, `dmg_max1` = 78.758,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 38455;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 6, `stat_value3` =
    9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 75.199, `dmg_max1` = 139.553, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101645, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 38456;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 6, `stat_value3` =
    9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 75.227, `dmg_max1` = 139.604, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101645, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 38457;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 15, `stat_value3`
    = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101648, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 38458;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 15, `stat_value3`
    = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101648, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 38459;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 6, `stat_value3` =
    6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 84.884, `dmg_max1` = 157.896, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101645, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 38460;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 9, `stat_value3`
    = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 39.531, `dmg_max1` = 73.719,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 38461;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 12, `stat_value3`
    = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 1591, `block` = 46, `spellid_1` = 0, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101648, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 38462;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 12, `stat_value3`
    = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 1591, `block` = 46, `spellid_1` = 0, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101648, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 38463;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 6, `stat_value3` =
    6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 84.884, `dmg_max1` = 157.896, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101645, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 38464;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 9, `stat_value3`
    = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 39.531, `dmg_max1` = 73.719,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 38465;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0, `stat_value3` =
    0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 158.265, `dmg_max1` = 237.928, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 59731, `spellid_2` = 11789, `spellid_3` = 0, `spellid_4` = 101696, `spellid_5` =
    0, `spelltrigger_4` = 1
WHERE `entry` = 44050;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6, `stat_value3` =
    8, `stat_value4` = 16, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 44.781, `dmg_max1` = 83.569, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 44051;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 10, `stat_value3`
    = 84, `stat_value4` = 10, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 27.801, `dmg_max1` = 88.575,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44052;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 11, `stat_value3`
    = 27, `stat_value4` = 28, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 145.47, `dmg_max1` = 218.69,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101696,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44053;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 19, `stat_value3`
    = 19, `stat_value4` = 38, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 335, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44054;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 17, `stat_value3`
    = 19, `stat_value4` = 22, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 335, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44055;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 28, `stat_value2` = 19, `stat_value3`
    = 14, `stat_value4` = 9, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 497, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44057;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 15, `stat_value3`
    = 25, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 497, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44058;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 19, `stat_value3`
    = 28, `stat_value4` = 28, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 390, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44059;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 16, `stat_value3`
    = 14, `stat_value4` = 27, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 390, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44060;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 14, `stat_value3`
    = 19, `stat_value4` = 22, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 262, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44061;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 19, `stat_value3`
    = 13, `stat_value4` = 22, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 262, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44062;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 0, `stat_value3`
    = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 59818, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44073;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 0, `stat_value3`
    = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 59787, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44074;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 12, `stat_value3`
    = 14, `stat_value4` = 17, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 148, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44104;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 28, `stat_value2` = 17, `stat_value3`
    = 14, `stat_value4` = 7, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44106;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 7, `stat_value3` =
    4, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 72.86, `dmg_max1` = 135.237, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101645, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 44108;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 22, `stat_value3`
    = 38, `stat_value4` = 9, `stat_value5` = 14, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 319, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44109;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 19, `stat_value3`
    = 22, `stat_value4` = 15, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 319, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44110;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 16, `stat_value3`
    = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 374, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44111;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 14, `stat_value3`
    = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 374, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44112;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 10, `stat_value3`
    = 11, `stat_value4` = 17, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 200, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44116;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 43, `stat_value2` = 16, `stat_value3`
    = 17, `stat_value4` = 21, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 294, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44117;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 5, `stat_value3`
    = 12, `stat_value4` = 3, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 71.844, `dmg_max1` = 133.649,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101645,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44118;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 14, `stat_value3`
    = 21, `stat_value4` = 7, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 313, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44120;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 10, `stat_value3`
    = 17, `stat_value4` = 11, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 313, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44121;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 19, `stat_value3`
    = 22, `stat_value4` = 16, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 345, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44122;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 19, `stat_value3`
    = 22, `stat_value4` = 15, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 436, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44123;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 8, `stat_value3` =
    16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 42.154, `dmg_max1` = 63.546, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 44166;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 8, `stat_value3` =
    10, `stat_value4` = 13, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 125, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44167;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 19, `stat_value3`
    = 11, `stat_value4` = 25, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 272, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44170;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 9, `stat_value3`
    = 9, `stat_value4` = 19, `stat_value5` = 9, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 6, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 294, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101736, `spellid_5` = 101625, `spelltrigger_5` = 1
WHERE `entry` = 44171;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 8, `stat_value3` =
    6, `stat_value4` = 8, `stat_value5` = 85, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 19.03, `dmg_max1` = 60.309, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 44173;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 38, `stat_value2` = 14, `stat_value3`
    = 28, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 77, `block` = 0, `dmg_min1` = 59.464, `dmg_max1` = 89.348,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101696,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44174;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 206, `stat_value1` = 10, `stat_value2` = 12,
    `stat_value3` = 10, `stat_value4` = 17, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 281, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44176;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 2886, `stat_value1` = 19, `stat_value2` = 16,
    `stat_value3` = 15, `stat_value4` = 27, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 294, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44179;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 20, `stat_value3`
    = 12, `stat_value4` = 14, `stat_value5` = 33, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 342, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44180;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 79, `stat_value1` = 14, `stat_value2` = 16,
    `stat_value3` = 13, `stat_value4` = 21, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 269, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44181;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 14, `stat_value3`
    = 11, `stat_value4` = 16, `stat_value5` = 18, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 352, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44182;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 28, `stat_value3`
    = 13, `stat_value4` = 11, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 406, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44183;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 8, `stat_value3` =
    13, `stat_value4` = 9, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 39.637, `dmg_max1` = 73.612, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 44187;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 12, `stat_value3`
    = 7, `stat_value4` = 8, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 125, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44188;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 14, `stat_value3`
    = 9, `stat_value4` = 7, `stat_value5` = 28, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 222, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44189;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 14, `stat_value3`
    = 14, `stat_value4` = 28, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44190;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 12, `stat_value3`
    = 6, `stat_value4` = 8, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 68.719, `dmg_max1` = 127.581,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44192;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 8, `stat_value3` =
    7, `stat_value4` = 11, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 54.302, `dmg_max1` = 81.598, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 44193;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 15, `stat_value3`
    = 19, `stat_value4` = 22, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 294, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44194;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 16, `stat_value3`
    = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 374, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44195;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 14, `stat_value3`
    = 11, `stat_value4` = 17, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 148, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44196;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 699975, `stat_value1` = 8, `stat_value2` = 8,
    `stat_value3` = 6, `stat_value4` = 13, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 212, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44197;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 28, `stat_value3`
    = 12, `stat_value4` = 14, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 497, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44198;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 6, `stat_value3`
    = 6, `stat_value4` = 6, `stat_value5` = 85, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 24.54, `dmg_max1` = 78.408,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44199;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 79, `stat_value1` = 8, `stat_value2` = 8, `stat_value3`
    = 7, `stat_value4` = 12, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 111, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44200;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 21, `stat_value3`
    = 14, `stat_value4` = 7, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 343, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44201;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 79, `stat_value1` = 14, `stat_value2` = 14,
    `stat_value3` = 14, `stat_value4` = 21, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 234, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44202;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 10, `stat_value3`
    = 10, `stat_value4` = 27, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 260, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44203;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 13, `stat_value3`
    = 14, `stat_value4` = 26, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 321, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44204;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 27, `stat_value2` = 32, `stat_value3`
    = 25, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 570, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44205;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 8, `stat_value3` =
    4, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 64.715, `dmg_max1` = 120.26, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101645, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 44214;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 11, `stat_value3`
    = 7, `stat_value4` = 14, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 125, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44216;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 79, `stat_value1` = 14, `stat_value2` = 19,
    `stat_value3` = 22, `stat_value4` = 11, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 436, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44239;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 68, `stat_value1` = 28, `stat_value2` = 19,
    `stat_value3` = 8, `stat_value4` = 13, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 436, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44240;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 8, `stat_value3` =
    12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 66.996, `dmg_max1` = 124.421, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 44241;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 10, `stat_value3`
    = 8, `stat_value4` = 13, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 125, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44242;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 21, `stat_value3`
    = 9, `stat_value4` = 28, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 343, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44243;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 24, `stat_value2` = 20, `stat_value3`
    = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 145.648, `dmg_max1` = 218.621,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101696,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44244;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 4, `stat_value2` = 3, `stat_value3` =
    16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0, `stat_value9`
    = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0, `shadow_res` = 0,
    `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 70.133, `dmg_max1` = 130.837, `dmg_min2` = 0.0,
    `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101645, `spellid_5` = 0,
    `spelltrigger_4` = 1
WHERE `entry` = 44245;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 21, `stat_value3`
    = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 404, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44247;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 14, `stat_value3`
    = 15, `stat_value4` = 19, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 319, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44248;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 41, `stat_value2` = 15, `stat_value3`
    = 16, `stat_value4` = 8, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 145.086, `dmg_max1` = 217.629,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101696,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44249;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 6, `stat_value3`
    = 6, `stat_value4` = 8, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 81.482, `dmg_max1` = 122.368,
    `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0, `spellid_4` = 101648,
    `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44250;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 14, `stat_value3`
    = 10, `stat_value4` = 17, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 200, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44256;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 11, `stat_value3`
    = 8, `stat_value4` = 14, `stat_value5` = 22, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 294, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44257;

UPDATE `item_template`
SET `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 9, `stat_value3`
    = 9, `stat_value4` = 12, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 200, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44258;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 14, `stat_value3`
    = 10, `stat_value4` = 16, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` = 0,
    `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44283;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 2886, `stat_value1` = 25, `stat_value2` = 19,
    `stat_value3` = 19, `stat_value4` = 14, `stat_value5` = 29, `stat_value6` = 0, `stat_value7` = 0, `stat_value8`
    = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 509, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44295;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 80, `stat_value1` = 27, `stat_value2` = 19,
    `stat_value3` = 23, `stat_value4` = 12, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 527, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44296;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 14, `stat_value3`
    = 18, `stat_value4` = 34, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 300, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44297;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 14, `stat_value3`
    = 15, `stat_value4` = 21, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 192, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44302;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 50, `stat_value2` = 24, `stat_value3`
    = 19, `stat_value4` = 19, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 437, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44303;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 2881, `stat_value1` = 19, `stat_value2` = 19,
    `stat_value3` = 15, `stat_value4` = 34, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 450, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101638, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44305;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 2886, `stat_value1` = 14, `stat_value2` = 20,
    `stat_value3` = 18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 445, `block` = 0, `spellid_1` = 0, `spellid_2` = 0, `spellid_3` =
    0, `spellid_4` = 101625, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 44306;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 21, `stat_value3`
    = 9, `stat_value4` = 9, `stat_value5` = 8, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 71653, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 50375;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 14, `stat_value3`
    = 12, `stat_value4` = 9, `stat_value5` = 9, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 71650, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 50376;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 10, `stat_value3`
    = 10, `stat_value4` = 10, `stat_value5` = 8, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 71581, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 50377;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 10, `stat_value3`
    = 10, `stat_value4` = 9, `stat_value5` = 7, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 71655, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 50378;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 10, `stat_value3`
    = 10, `stat_value4` = 10, `stat_value5` = 8, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 71581, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 50384;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 10, `stat_value3`
    = 10, `stat_value4` = 9, `stat_value5` = 7, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 71655, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 50386;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 14, `stat_value3`
    = 12, `stat_value4` = 9, `stat_value5` = 9, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 71650, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 50387;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 20, `stat_value3`
    = 9, `stat_value4` = 9, `stat_value5` = 8, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 71653, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 50388;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 10, `stat_value3`
    = 10, `stat_value4` = 9, `stat_value5` = 7, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 71581, `spellid_2` = 72417,
    `spellid_3` = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 50397;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 206, `stat_value1` = 14, `stat_value2` = 10,
    `stat_value3` = 10, `stat_value4` = 9, `stat_value5` = 7, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 71581, `spellid_2` = 72417,
    `spellid_3` = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 50398;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 10, `stat_value3`
    = 10, `stat_value4` = 8, `stat_value5` = 6, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 71655, `spellid_2` = 72419,
    `spellid_3` = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 50399;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 2881, `stat_value1` = 16, `stat_value2` = 10,
    `stat_value3` = 10, `stat_value4` = 8, `stat_value5` = 6, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 71655, `spellid_2` = 72419,
    `spellid_3` = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 50400;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 13, `stat_value3`
    = 11, `stat_value4` = 8, `stat_value5` = 8, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 71650, `spellid_2` = 72413,
    `spellid_3` = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 50401;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 74, `stat_value1` = 18, `stat_value2` = 12,
    `stat_value3` = 11, `stat_value4` = 8, `stat_value5` = 8, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 71650, `spellid_2` = 72413,
    `spellid_3` = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 50402;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 19, `stat_value3`
    = 8, `stat_value4` = 8, `stat_value5` = 7, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 71653, `spellid_2` = 72415,
    `spellid_3` = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 50403;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 1563, `stat_value1` = 9, `stat_value2` = 17,
    `stat_value3` = 8, `stat_value4` = 8, `stat_value5` = 7, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 71653, `spellid_2` = 72415,
    `spellid_3` = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 50404;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 16, `stat_value3`
    = 9, `stat_value4` = 9, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 73961, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 52569;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 16, `stat_value3`
    = 9, `stat_value4` = 9, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 73961, `spellid_2` = 0, `spellid_3`
    = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 52570;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 14, `stat_value3`
    = 8, `stat_value4` = 8, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` = 0,
    `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 73961, `spellid_2` = 72413,
    `spellid_3` = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 52571;

UPDATE `item_template`
SET `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 68, `stat_value1` = 13, `stat_value2` = 14,
    `stat_value3` = 8, `stat_value4` = 8, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0, `stat_value8` =
    0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0, `frost_res` = 0,
    `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_1` = 73961, `spellid_2` = 72413,
    `spellid_3` = 0, `spellid_4` = 101620, `spellid_5` = 0, `spelltrigger_4` = 1
WHERE `entry` = 52572;

UPDATE `item_template` SET `RequiredLevel` = 60
WHERE `RequiredLevel` > 60 AND `entry` IN (
    39878, 43955, 44049, 44064, 44065, 44071, 44072, 44129, 44130, 44131, 44132, 44133, 44134, 44135, 44136, 44137,
    44138, 44139, 44140, 44141, 44149, 44150, 44152, 44159, 44701, 44702, 46813, 46814, 50335, 50336, 50337, 50338,
    50367, 50368, 50369, 50370, 50372, 50373);

DELETE FROM `coa_zone_property_mapping` WHERE `zone_id` = 3520 AND `entry` = 32694;
INSERT INTO `coa_zone_property_mapping`
    (`zone_id`, `entry`, `original_property`, `scaled_property`)
VALUES
(3520, 32694, 310, 310),
(3520, 32694, 311, 310),
(3520, 32694, 313, 310),
(3520, 32694, 339, 339),
(3520, 32694, 340, 339),
(3520, 32694, 343, 339),
(3520, 32694, 360, 360),
(3520, 32694, 361, 360),
(3520, 32694, 364, 360),
(3520, 32694, 390, 390),
(3520, 32694, 391, 390),
(3520, 32694, 395, 390),
(3520, 32694, 419, 419),
(3520, 32694, 420, 419),
(3520, 32694, 423, 419),
(3520, 32694, 448, 448),
(3520, 32694, 451, 448),
(3520, 32694, 457, 448),
(3520, 32694, 540, 19604),
(3520, 32694, 793, 793),
(3520, 32694, 795, 793),
(3520, 32694, 801, 793),
(3520, 32694, 876, 876),
(3520, 32694, 882, 876),
(3520, 32694, 1046, 1046),
(3520, 32694, 1049, 1046),
(3520, 32694, 1052, 1046),
(3520, 32694, 1216, 20613),
(3520, 32694, 8503, 8503),
(3520, 32694, 8504, 8504),
(3520, 32694, 8511, 8511),
(3520, 32694, 8512, 8512),
(3520, 32694, 8513, 8513),
(3520, 32694, 8514, 8514),
(3520, 32694, 8515, 8515),
(3520, 32694, 8516, 8516),
(3520, 32694, 8517, 8517),
(3520, 32694, 8518, 8518),
(3520, 32694, 8519, 8519),
(3520, 32694, 8520, 8520),
(3520, 32694, 8522, 8522),
(3520, 32694, 8523, 8523),
(3520, 32694, 8524, 8524),
(3520, 32694, 8525, 8525),
(3520, 32694, 8526, 8526),
(3520, 32694, 8527, 8527),
(3520, 32694, 8528, 8528),
(3520, 32694, 8531, 8531),
(3520, 32694, 8532, 8532),
(3520, 32694, 8533, 8533),
(3520, 32694, 8534, 8534),
(3520, 32694, 8535, 8535),
(3520, 32694, 8536, 8536),
(3520, 32694, 8537, 8537),
(3520, 32694, 8538, 8538),
(3520, 32694, 8539, 8539),
(3520, 32694, 8540, 8540),
(3520, 32694, 8541, 8541),
(3520, 32694, 8542, 8542),
(3520, 32694, 8543, 8543),
(3520, 32694, 8544, 8544),
(3520, 32694, 8545, 8545),
(3520, 32694, 8546, 8546),
(3520, 32694, 8547, 8547),
(3520, 32694, 8548, 8548),
(3520, 32694, 8549, 8549),
(3520, 32694, 8550, 8550),
(3520, 32694, 8551, 8551),
(3520, 32694, 8552, 8552),
(3520, 32694, 8553, 8553),
(3520, 32694, 8554, 8554),
(3520, 32694, 8555, 8555),
(3520, 32694, 8557, 8557),
(3520, 32694, 8558, 8558),
(3520, 32694, 8559, 8559),
(3520, 32694, 8560, 8560),
(3520, 32694, 8561, 8561),
(3520, 32694, 8562, 8562),
(3520, 32694, 8563, 8563),
(3520, 32694, 8564, 8564),
(3520, 32694, 8565, 8565),
(3520, 32694, 8566, 8566),
(3520, 32694, 8567, 8567),
(3520, 32694, 8568, 8568),
(3520, 32694, 8569, 8569),
(3520, 32694, 8570, 8570),
(3520, 32694, 8571, 8571),
(3520, 32694, 8572, 8572),
(3520, 32694, 8574, 8574),
(3520, 32694, 8575, 8575),
(3520, 32694, 8577, 8577),
(3520, 32694, 8578, 8578),
(3520, 32694, 8579, 8579),
(3520, 32694, 8581, 8581),
(3520, 32694, 8582, 8582),
(3520, 32694, 8631, 8531),
(3520, 32694, 8632, 8532),
(3520, 32694, 8633, 8533),
(3520, 32694, 8634, 8534),
(3520, 32694, 8635, 8535),
(3520, 32694, 8636, 8536),
(3520, 32694, 8637, 8537),
(3520, 32694, 8638, 8538),
(3520, 32694, 8639, 8539),
(3520, 32694, 8640, 8540),
(3520, 32694, 8641, 8541),
(3520, 32694, 8642, 8542),
(3520, 32694, 8643, 8543),
(3520, 32694, 8644, 8544),
(3520, 32694, 8645, 8545),
(3520, 32694, 8646, 8546),
(3520, 32694, 8647, 8547),
(3520, 32694, 8648, 8548),
(3520, 32694, 8649, 8549),
(3520, 32694, 8650, 8550),
(3520, 32694, 8651, 8551),
(3520, 32694, 8652, 8552),
(3520, 32694, 8653, 8553),
(3520, 32694, 8654, 8554),
(3520, 32694, 8655, 8555),
(3520, 32694, 8659, 8559),
(3520, 32694, 8662, 8562),
(3520, 32694, 8663, 8563),
(3520, 32694, 8664, 8564),
(3520, 32694, 8665, 8565),
(3520, 32694, 8666, 8566),
(3520, 32694, 8667, 8567),
(3520, 32694, 8668, 8568),
(3520, 32694, 8669, 8569),
(3520, 32694, 8672, 8572),
(3520, 32694, 8700, 390),
(3520, 32694, 8701, 793),
(3520, 32694, 8702, 876),
(3520, 32694, 8703, 8503),
(3520, 32694, 8704, 8504),
(3520, 32694, 8705, 19636),
(3520, 32694, 8706, 19637),
(3520, 32694, 8707, 19638),
(3520, 32694, 8708, 19639),
(3520, 32694, 8709, 19640),
(3520, 32694, 8710, 19641),
(3520, 32694, 8711, 8511),
(3520, 32694, 8712, 8512),
(3520, 32694, 8713, 8513),
(3520, 32694, 8714, 8514),
(3520, 32694, 8715, 8515),
(3520, 32694, 8716, 8516),
(3520, 32694, 8717, 8517),
(3520, 32694, 8718, 8518),
(3520, 32694, 8719, 8519),
(3520, 32694, 8720, 8520),
(3520, 32694, 8721, 19652),
(3520, 32694, 8722, 8522),
(3520, 32694, 8723, 8523),
(3520, 32694, 8724, 8524),
(3520, 32694, 8725, 8525),
(3520, 32694, 8726, 8526),
(3520, 32694, 8727, 8527),
(3520, 32694, 8728, 8528),
(3520, 32694, 8729, 419),
(3520, 32694, 8730, 1046),
(3520, 32694, 8731, 8531),
(3520, 32694, 8732, 8532),
(3520, 32694, 8733, 8533),
(3520, 32694, 8734, 8534),
(3520, 32694, 8735, 8535),
(3520, 32694, 8736, 8536),
(3520, 32694, 8737, 8537),
(3520, 32694, 8738, 8538),
(3520, 32694, 8739, 8539),
(3520, 32694, 8740, 8540),
(3520, 32694, 8741, 8541),
(3520, 32694, 8742, 8542),
(3520, 32694, 8743, 8543),
(3520, 32694, 8744, 8544),
(3520, 32694, 8745, 8545),
(3520, 32694, 8746, 8546),
(3520, 32694, 8747, 8547),
(3520, 32694, 8748, 8548),
(3520, 32694, 8749, 8549),
(3520, 32694, 8750, 8550),
(3520, 32694, 8751, 8551),
(3520, 32694, 8752, 8552),
(3520, 32694, 8753, 8553),
(3520, 32694, 8754, 8554),
(3520, 32694, 8755, 8555),
(3520, 32694, 8756, 339),
(3520, 32694, 8757, 8557),
(3520, 32694, 8758, 8558),
(3520, 32694, 8759, 8559),
(3520, 32694, 8760, 8560),
(3520, 32694, 8761, 8561),
(3520, 32694, 8762, 8562),
(3520, 32694, 8763, 8563),
(3520, 32694, 8764, 8564),
(3520, 32694, 8765, 8565),
(3520, 32694, 8766, 8566),
(3520, 32694, 8767, 8567),
(3520, 32694, 8768, 8568),
(3520, 32694, 8769, 8569),
(3520, 32694, 8770, 8570),
(3520, 32694, 8771, 8571),
(3520, 32694, 8772, 8572),
(3520, 32694, 8773, 19660),
(3520, 32694, 8774, 8574),
(3520, 32694, 8775, 8575),
(3520, 32694, 8776, 19663),
(3520, 32694, 8777, 8577),
(3520, 32694, 8778, 8578),
(3520, 32694, 8779, 8579),
(3520, 32694, 8780, 19667),
(3520, 32694, 8781, 8581),
(3520, 32694, 8782, 8582),
(3520, 32694, 9506, 9506),
(3520, 32694, 9507, 9507),
(3520, 32694, 9508, 9508),
(3520, 32694, 9509, 9509),
(3520, 32694, 9511, 9511),
(3520, 32694, 9512, 9512),
(3520, 32694, 9513, 9513),
(3520, 32694, 9514, 9514),
(3520, 32694, 9515, 9515),
(3520, 32694, 9516, 9516),
(3520, 32694, 9517, 9517),
(3520, 32694, 9518, 9518),
(3520, 32694, 9519, 9519),
(3520, 32694, 9520, 9520),
(3520, 32694, 9521, 9521),
(3520, 32694, 9522, 9522),
(3520, 32694, 9523, 9523),
(3520, 32694, 9524, 9524),
(3520, 32694, 9525, 9525),
(3520, 32694, 9526, 9526),
(3520, 32694, 9527, 9527),
(3520, 32694, 9528, 9528),
(3520, 32694, 9529, 9529),
(3520, 32694, 9530, 9530),
(3520, 32694, 9569, 9569),
(3520, 32694, 9570, 9570),
(3520, 32694, 9571, 9571),
(3520, 32694, 9572, 9572),
(3520, 32694, 9573, 9573),
(3520, 32694, 9574, 9574),
(3520, 32694, 9576, 9576),
(3520, 32694, 9577, 9577),
(3520, 32694, 9580, 9580),
(3520, 32694, 9581, 9581),
(3520, 32694, 9626, 9526),
(3520, 32694, 9700, 360),
(3520, 32694, 9701, 19601),
(3520, 32694, 9702, 21602),
(3520, 32694, 9703, 448),
(3520, 32694, 9704, 19604),
(3520, 32694, 9705, 19605),
(3520, 32694, 9706, 9506),
(3520, 32694, 9707, 9507),
(3520, 32694, 9708, 9508),
(3520, 32694, 9709, 9509),
(3520, 32694, 9710, 19610),
(3520, 32694, 9711, 9511),
(3520, 32694, 9712, 9512),
(3520, 32694, 9713, 9513),
(3520, 32694, 9714, 9514),
(3520, 32694, 9715, 9515),
(3520, 32694, 9716, 9516),
(3520, 32694, 9717, 9517),
(3520, 32694, 9718, 9518),
(3520, 32694, 9719, 9519),
(3520, 32694, 9720, 9520),
(3520, 32694, 9721, 9521),
(3520, 32694, 9722, 9522),
(3520, 32694, 9723, 9523),
(3520, 32694, 9724, 9524),
(3520, 32694, 9725, 9525),
(3520, 32694, 9726, 9526),
(3520, 32694, 9727, 9527),
(3520, 32694, 9728, 9528),
(3520, 32694, 9729, 9529),
(3520, 32694, 9730, 9530),
(3520, 32694, 9768, 19668),
(3520, 32694, 9769, 9569),
(3520, 32694, 9770, 9570),
(3520, 32694, 9771, 9571),
(3520, 32694, 9772, 9572),
(3520, 32694, 9773, 9573),
(3520, 32694, 9774, 9574),
(3520, 32694, 9775, 19675),
(3520, 32694, 9776, 9576),
(3520, 32694, 9777, 9577),
(3520, 32694, 9778, 19678),
(3520, 32694, 9779, 19679),
(3520, 32694, 9780, 9580),
(3520, 32694, 9781, 9581),
(3520, 32694, 9782, 19682),
(3520, 32694, 10515, 10515),
(3520, 32694, 10516, 10516),
(3520, 32694, 10517, 10517),
(3520, 32694, 10518, 10518),
(3520, 32694, 10519, 10519),
(3520, 32694, 10520, 10520),
(3520, 32694, 10521, 10521),
(3520, 32694, 10522, 10522),
(3520, 32694, 10523, 10523),
(3520, 32694, 10524, 10524),
(3520, 32694, 10570, 10570),
(3520, 32694, 10571, 10571),
(3520, 32694, 10572, 10572),
(3520, 32694, 10573, 10573),
(3520, 32694, 10574, 10574),
(3520, 32694, 10575, 10575),
(3520, 32694, 10576, 10576),
(3520, 32694, 10577, 10577),
(3520, 32694, 10578, 10578),
(3520, 32694, 10579, 10579),
(3520, 32694, 10580, 10580),
(3520, 32694, 10581, 10581),
(3520, 32694, 10582, 10582),
(3520, 32694, 10679, 10579),
(3520, 32694, 10682, 10582),
(3520, 32694, 10701, 310),
(3520, 32694, 10713, 20613),
(3520, 32694, 10714, 20614),
(3520, 32694, 10715, 10515),
(3520, 32694, 10716, 10516),
(3520, 32694, 10717, 10517),
(3520, 32694, 10718, 10518),
(3520, 32694, 10719, 10519),
(3520, 32694, 10720, 10520),
(3520, 32694, 10721, 10521),
(3520, 32694, 10722, 10522),
(3520, 32694, 10723, 10523),
(3520, 32694, 10724, 10524),
(3520, 32694, 10770, 10570),
(3520, 32694, 10771, 10571),
(3520, 32694, 10772, 10572),
(3520, 32694, 10773, 10573),
(3520, 32694, 10774, 10574),
(3520, 32694, 10775, 10575),
(3520, 32694, 10776, 10576),
(3520, 32694, 10777, 10577),
(3520, 32694, 10778, 10578),
(3520, 32694, 10779, 10579),
(3520, 32694, 10780, 10580),
(3520, 32694, 10781, 10581),
(3520, 32694, 10782, 10582),
(3520, 32694, 11503, 11503),
(3520, 32694, 11509, 11509),
(3520, 32694, 11513, 11513),
(3520, 32694, 11514, 11514),
(3520, 32694, 11526, 11526),
(3520, 32694, 11527, 11527),
(3520, 32694, 11528, 11528),
(3520, 32694, 11529, 11529),
(3520, 32694, 11531, 11531),
(3520, 32694, 11532, 11532),
(3520, 32694, 11533, 11533),
(3520, 32694, 11534, 11534),
(3520, 32694, 11536, 11536),
(3520, 32694, 11545, 11545),
(3520, 32694, 11546, 11546),
(3520, 32694, 11548, 11548),
(3520, 32694, 11549, 11549),
(3520, 32694, 11550, 11550),
(3520, 32694, 11551, 11551),
(3520, 32694, 11552, 11552),
(3520, 32694, 11553, 11553),
(3520, 32694, 11554, 11554),
(3520, 32694, 11555, 11555),
(3520, 32694, 11556, 11556),
(3520, 32694, 11558, 11558),
(3520, 32694, 11559, 11559),
(3520, 32694, 11560, 11560),
(3520, 32694, 11561, 11561),
(3520, 32694, 11562, 11562),
(3520, 32694, 11563, 11563),
(3520, 32694, 11564, 11564),
(3520, 32694, 11565, 11565),
(3520, 32694, 11566, 11566),
(3520, 32694, 11567, 11567),
(3520, 32694, 11568, 11568),
(3520, 32694, 11569, 11569),
(3520, 32694, 11570, 11570),
(3520, 32694, 11571, 11571),
(3520, 32694, 11572, 11572),
(3520, 32694, 11573, 11573),
(3520, 32694, 11574, 11574),
(3520, 32694, 11575, 11575),
(3520, 32694, 11576, 11576),
(3520, 32694, 11577, 11577),
(3520, 32694, 11578, 11578),
(3520, 32694, 11579, 11579),
(3520, 32694, 11580, 11580),
(3520, 32694, 11581, 11581),
(3520, 32694, 11582, 11582),
(3520, 32694, 11680, 11580),
(3520, 32694, 11701, 21601),
(3520, 32694, 11703, 11503),
(3520, 32694, 11704, 21604),
(3520, 32694, 11709, 11509),
(3520, 32694, 11710, 21610),
(3520, 32694, 11713, 11513),
(3520, 32694, 11714, 11514),
(3520, 32694, 11726, 11526),
(3520, 32694, 11727, 11527),
(3520, 32694, 11728, 11528),
(3520, 32694, 11729, 11529),
(3520, 32694, 11730, 21630),
(3520, 32694, 11731, 11531),
(3520, 32694, 11732, 11532),
(3520, 32694, 11733, 11533),
(3520, 32694, 11734, 11534),
(3520, 32694, 11735, 21635),
(3520, 32694, 11736, 11536),
(3520, 32694, 11738, 21638),
(3520, 32694, 11741, 21641),
(3520, 32694, 11742, 21642),
(3520, 32694, 11745, 11545),
(3520, 32694, 11746, 11546),
(3520, 32694, 11748, 11548),
(3520, 32694, 11749, 11549),
(3520, 32694, 11750, 11550),
(3520, 32694, 11751, 11551),
(3520, 32694, 11752, 11552),
(3520, 32694, 11753, 11553),
(3520, 32694, 11754, 11554),
(3520, 32694, 11755, 11555),
(3520, 32694, 11756, 11556),
(3520, 32694, 11758, 11558),
(3520, 32694, 11759, 11559),
(3520, 32694, 11760, 11560),
(3520, 32694, 11761, 11561),
(3520, 32694, 11762, 11562),
(3520, 32694, 11763, 11563),
(3520, 32694, 11764, 11564),
(3520, 32694, 11765, 11565),
(3520, 32694, 11766, 11566),
(3520, 32694, 11767, 11567),
(3520, 32694, 11768, 11568),
(3520, 32694, 11769, 11569),
(3520, 32694, 11770, 11570),
(3520, 32694, 11771, 11571),
(3520, 32694, 11772, 11572),
(3520, 32694, 11773, 11573),
(3520, 32694, 11774, 11574),
(3520, 32694, 11775, 11575),
(3520, 32694, 11776, 11576),
(3520, 32694, 11777, 11577),
(3520, 32694, 11778, 11578),
(3520, 32694, 11779, 11579),
(3520, 32694, 11780, 11580),
(3520, 32694, 11781, 11581),
(3520, 32694, 11782, 11582),
(3520, 32694, 19601, 19601),
(3520, 32694, 19602, 21602),
(3520, 32694, 19604, 19604),
(3520, 32694, 19605, 19605),
(3520, 32694, 19606, 9506),
(3520, 32694, 19607, 9507),
(3520, 32694, 19608, 9508),
(3520, 32694, 19609, 9509),
(3520, 32694, 19610, 19610),
(3520, 32694, 19611, 9511),
(3520, 32694, 19612, 9512),
(3520, 32694, 19613, 9513),
(3520, 32694, 19614, 9514),
(3520, 32694, 19615, 9515),
(3520, 32694, 19616, 9516),
(3520, 32694, 19617, 9517),
(3520, 32694, 19618, 9518),
(3520, 32694, 19619, 9519),
(3520, 32694, 19620, 9520),
(3520, 32694, 19621, 9521),
(3520, 32694, 19622, 9522),
(3520, 32694, 19623, 9523),
(3520, 32694, 19624, 9524),
(3520, 32694, 19625, 9525),
(3520, 32694, 19626, 9526),
(3520, 32694, 19627, 9527),
(3520, 32694, 19628, 9528),
(3520, 32694, 19629, 9529),
(3520, 32694, 19630, 9530),
(3520, 32694, 19634, 8503),
(3520, 32694, 19635, 8504),
(3520, 32694, 19636, 19636),
(3520, 32694, 19637, 19637),
(3520, 32694, 19638, 19638),
(3520, 32694, 19639, 19639),
(3520, 32694, 19640, 19640),
(3520, 32694, 19641, 19641),
(3520, 32694, 19642, 8511),
(3520, 32694, 19643, 8512),
(3520, 32694, 19644, 8513),
(3520, 32694, 19645, 8514),
(3520, 32694, 19646, 8515),
(3520, 32694, 19647, 8516),
(3520, 32694, 19648, 8517),
(3520, 32694, 19649, 8518),
(3520, 32694, 19650, 8519),
(3520, 32694, 19651, 8520),
(3520, 32694, 19652, 19652),
(3520, 32694, 19653, 8522),
(3520, 32694, 19654, 8523),
(3520, 32694, 19655, 8524),
(3520, 32694, 19656, 8525),
(3520, 32694, 19657, 8526),
(3520, 32694, 19658, 8527),
(3520, 32694, 19659, 8528),
(3520, 32694, 19660, 19660),
(3520, 32694, 19661, 8574),
(3520, 32694, 19662, 8575),
(3520, 32694, 19663, 19663),
(3520, 32694, 19664, 8577),
(3520, 32694, 19665, 8578),
(3520, 32694, 19666, 8579),
(3520, 32694, 19667, 19667),
(3520, 32694, 19668, 19668),
(3520, 32694, 19669, 9569),
(3520, 32694, 19670, 9570),
(3520, 32694, 19671, 9571),
(3520, 32694, 19672, 9572),
(3520, 32694, 19673, 9573),
(3520, 32694, 19674, 9574),
(3520, 32694, 19675, 19675),
(3520, 32694, 19676, 9576),
(3520, 32694, 19677, 9577),
(3520, 32694, 19678, 19678),
(3520, 32694, 19679, 19679),
(3520, 32694, 19680, 9580),
(3520, 32694, 19681, 9581),
(3520, 32694, 19682, 19682),
(3520, 32694, 19701, 19601),
(3520, 32694, 19705, 19605),
(3520, 32694, 19707, 9507),
(3520, 32694, 19708, 9508),
(3520, 32694, 19710, 19610),
(3520, 32694, 19711, 9511),
(3520, 32694, 19713, 9513),
(3520, 32694, 19715, 9515),
(3520, 32694, 19718, 9518),
(3520, 32694, 19721, 9521),
(3520, 32694, 19722, 9522),
(3520, 32694, 19724, 9524),
(3520, 32694, 19729, 9529),
(3520, 32694, 19735, 8504),
(3520, 32694, 19736, 19636),
(3520, 32694, 19737, 19637),
(3520, 32694, 19738, 19638),
(3520, 32694, 19739, 19639),
(3520, 32694, 19740, 19640),
(3520, 32694, 19741, 19641),
(3520, 32694, 19746, 8515),
(3520, 32694, 19747, 8516),
(3520, 32694, 19760, 19660),
(3520, 32694, 19763, 19663),
(3520, 32694, 19764, 8577),
(3520, 32694, 19765, 8578),
(3520, 32694, 19767, 19667),
(3520, 32694, 19768, 19668),
(3520, 32694, 19769, 9569),
(3520, 32694, 19770, 9570),
(3520, 32694, 19772, 9572),
(3520, 32694, 19774, 9574),
(3520, 32694, 19775, 19675),
(3520, 32694, 19777, 9577),
(3520, 32694, 19779, 19679),
(3520, 32694, 19780, 9580),
(3520, 32694, 19782, 19682),
(3520, 32694, 20613, 20613),
(3520, 32694, 20614, 20614),
(3520, 32694, 20615, 10515),
(3520, 32694, 20616, 10516),
(3520, 32694, 20617, 10517),
(3520, 32694, 20618, 10518),
(3520, 32694, 20619, 10519),
(3520, 32694, 20620, 10520),
(3520, 32694, 20621, 10521),
(3520, 32694, 20622, 10522),
(3520, 32694, 20623, 10523),
(3520, 32694, 20624, 10524),
(3520, 32694, 20668, 8581),
(3520, 32694, 20669, 8582),
(3520, 32694, 20671, 10571),
(3520, 32694, 20672, 10572),
(3520, 32694, 20673, 10573),
(3520, 32694, 20674, 10574),
(3520, 32694, 20676, 10576),
(3520, 32694, 20677, 10577),
(3520, 32694, 20680, 10580),
(3520, 32694, 20681, 10581),
(3520, 32694, 20714, 20614),
(3520, 32694, 20715, 10515),
(3520, 32694, 20718, 10518),
(3520, 32694, 20721, 10521),
(3520, 32694, 20722, 10522),
(3520, 32694, 20724, 10524),
(3520, 32694, 20768, 8581),
(3520, 32694, 20769, 8582),
(3520, 32694, 20770, 10570),
(3520, 32694, 20772, 10572),
(3520, 32694, 20774, 10574),
(3520, 32694, 20775, 10575),
(3520, 32694, 21601, 21601),
(3520, 32694, 21602, 21602),
(3520, 32694, 21603, 11503),
(3520, 32694, 21604, 21604),
(3520, 32694, 21609, 11509),
(3520, 32694, 21610, 21610),
(3520, 32694, 21613, 11513),
(3520, 32694, 21614, 11514),
(3520, 32694, 21626, 11526),
(3520, 32694, 21627, 11527),
(3520, 32694, 21628, 11528),
(3520, 32694, 21629, 11529),
(3520, 32694, 21630, 21630),
(3520, 32694, 21631, 11531),
(3520, 32694, 21632, 11532),
(3520, 32694, 21633, 11533),
(3520, 32694, 21634, 11534),
(3520, 32694, 21635, 21635),
(3520, 32694, 21636, 11536),
(3520, 32694, 21638, 21638),
(3520, 32694, 21641, 21641),
(3520, 32694, 21642, 21642),
(3520, 32694, 21645, 11545),
(3520, 32694, 21646, 11546),
(3520, 32694, 21648, 11548),
(3520, 32694, 21649, 11549),
(3520, 32694, 21650, 11550),
(3520, 32694, 21651, 11551),
(3520, 32694, 21652, 11552),
(3520, 32694, 21653, 11553),
(3520, 32694, 21654, 11554),
(3520, 32694, 21655, 11555),
(3520, 32694, 21656, 11556),
(3520, 32694, 21658, 11558),
(3520, 32694, 21661, 11561),
(3520, 32694, 21662, 11562),
(3520, 32694, 21663, 11563),
(3520, 32694, 21664, 11564),
(3520, 32694, 21665, 11565),
(3520, 32694, 21666, 11566),
(3520, 32694, 21667, 11567),
(3520, 32694, 21668, 11568),
(3520, 32694, 21669, 11569),
(3520, 32694, 21670, 11570),
(3520, 32694, 21671, 11571),
(3520, 32694, 21672, 11572),
(3520, 32694, 21673, 11573),
(3520, 32694, 21674, 11574),
(3520, 32694, 21675, 11575),
(3520, 32694, 21676, 11576),
(3520, 32694, 21677, 11577),
(3520, 32694, 21678, 11578),
(3520, 32694, 21679, 11579),
(3520, 32694, 21680, 11580),
(3520, 32694, 21681, 11581),
(3520, 32694, 21682, 11582),
(3520, 32694, 21701, 21601),
(3520, 32694, 21702, 21602),
(3520, 32694, 21703, 11503),
(3520, 32694, 21704, 21604),
(3520, 32694, 21710, 21610),
(3520, 32694, 21713, 11513),
(3520, 32694, 21726, 11526),
(3520, 32694, 21727, 11527),
(3520, 32694, 21728, 11528),
(3520, 32694, 21729, 11529),
(3520, 32694, 21730, 21630),
(3520, 32694, 21736, 11536),
(3520, 32694, 21738, 21638),
(3520, 32694, 21741, 21641),
(3520, 32694, 21742, 21642),
(3520, 32694, 21751, 11551),
(3520, 32694, 21752, 11552),
(3520, 32694, 21760, 11560),
(3520, 32694, 21763, 11563),
(3520, 32694, 21765, 11565),
(3520, 32694, 21767, 11567),
(3520, 32694, 21769, 11569),
(3520, 32694, 21772, 11572),
(3520, 32694, 21775, 11575),
(3520, 32694, 21776, 11576),
(3520, 32694, 21778, 11578);

DELETE FROM `item_enchantment_template` WHERE `entry` = 6032694;
INSERT INTO `item_enchantment_template` (`entry`, `ench`, `chance`)
VALUES
(6032694, 310, 0.471699),
(6032694, 339, 0.471699),
(6032694, 360, 0.471699),
(6032694, 390, 0.471699),
(6032694, 419, 0.471699),
(6032694, 448, 0.471699),
(6032694, 793, 0.471699),
(6032694, 876, 0.471699),
(6032694, 1046, 0.471699),
(6032694, 8503, 0.471699),
(6032694, 8504, 0.471699),
(6032694, 8511, 0.471699),
(6032694, 8512, 0.471699),
(6032694, 8513, 0.471699),
(6032694, 8514, 0.471699),
(6032694, 8515, 0.471699),
(6032694, 8516, 0.471699),
(6032694, 8517, 0.471699),
(6032694, 8518, 0.471699),
(6032694, 8519, 0.471699),
(6032694, 8520, 0.471699),
(6032694, 8522, 0.471699),
(6032694, 8523, 0.471699),
(6032694, 8524, 0.471699),
(6032694, 8525, 0.471699),
(6032694, 8526, 0.471699),
(6032694, 8527, 0.471699),
(6032694, 8528, 0.471699),
(6032694, 8531, 0.471699),
(6032694, 8532, 0.471699),
(6032694, 8533, 0.471699),
(6032694, 8534, 0.471699),
(6032694, 8535, 0.471699),
(6032694, 8536, 0.471699),
(6032694, 8537, 0.471699),
(6032694, 8538, 0.471699),
(6032694, 8539, 0.471699),
(6032694, 8540, 0.471699),
(6032694, 8541, 0.471699),
(6032694, 8542, 0.471699),
(6032694, 8543, 0.471699),
(6032694, 8544, 0.471699),
(6032694, 8545, 0.471699),
(6032694, 8546, 0.471699),
(6032694, 8547, 0.471699),
(6032694, 8548, 0.471699),
(6032694, 8549, 0.471699),
(6032694, 8550, 0.471699),
(6032694, 8551, 0.471699),
(6032694, 8552, 0.471699),
(6032694, 8553, 0.471699),
(6032694, 8554, 0.471699),
(6032694, 8555, 0.471699),
(6032694, 8557, 0.471699),
(6032694, 8558, 0.471699),
(6032694, 8559, 0.471699),
(6032694, 8560, 0.471699),
(6032694, 8561, 0.471699),
(6032694, 8562, 0.471699),
(6032694, 8563, 0.471699),
(6032694, 8564, 0.471699),
(6032694, 8565, 0.471699),
(6032694, 8566, 0.471699),
(6032694, 8567, 0.471699),
(6032694, 8568, 0.471699),
(6032694, 8569, 0.471699),
(6032694, 8570, 0.471699),
(6032694, 8571, 0.471699),
(6032694, 8572, 0.471699),
(6032694, 8574, 0.471699),
(6032694, 8575, 0.471699),
(6032694, 8577, 0.471699),
(6032694, 8578, 0.471699),
(6032694, 8579, 0.471699),
(6032694, 8581, 0.471699),
(6032694, 8582, 0.471699),
(6032694, 9506, 0.471699),
(6032694, 9507, 0.471699),
(6032694, 9508, 0.471699),
(6032694, 9509, 0.471699),
(6032694, 9511, 0.471699),
(6032694, 9512, 0.471699),
(6032694, 9513, 0.471699),
(6032694, 9514, 0.471699),
(6032694, 9515, 0.471699),
(6032694, 9516, 0.471699),
(6032694, 9517, 0.471699),
(6032694, 9518, 0.471699),
(6032694, 9519, 0.471699),
(6032694, 9520, 0.471699),
(6032694, 9521, 0.471699),
(6032694, 9522, 0.471699),
(6032694, 9523, 0.471699),
(6032694, 9524, 0.471699),
(6032694, 9525, 0.471699),
(6032694, 9526, 0.471699),
(6032694, 9527, 0.471699),
(6032694, 9528, 0.471699),
(6032694, 9529, 0.471699),
(6032694, 9530, 0.471699),
(6032694, 9569, 0.471699),
(6032694, 9570, 0.471699),
(6032694, 9571, 0.471699),
(6032694, 9572, 0.471699),
(6032694, 9573, 0.471699),
(6032694, 9574, 0.471699),
(6032694, 9576, 0.471699),
(6032694, 9577, 0.471699),
(6032694, 9580, 0.471699),
(6032694, 9581, 0.471699),
(6032694, 10515, 0.471699),
(6032694, 10516, 0.471699),
(6032694, 10517, 0.471699),
(6032694, 10518, 0.471699),
(6032694, 10519, 0.471699),
(6032694, 10520, 0.471699),
(6032694, 10521, 0.471699),
(6032694, 10522, 0.471699),
(6032694, 10523, 0.471699),
(6032694, 10524, 0.471699),
(6032694, 10570, 0.471699),
(6032694, 10571, 0.471699),
(6032694, 10572, 0.471699),
(6032694, 10573, 0.471699),
(6032694, 10574, 0.471699),
(6032694, 10575, 0.471699),
(6032694, 10576, 0.471699),
(6032694, 10577, 0.471699),
(6032694, 10578, 0.471699),
(6032694, 10579, 0.471699),
(6032694, 10580, 0.471699),
(6032694, 10581, 0.471699),
(6032694, 10582, 0.471699),
(6032694, 11503, 0.471699),
(6032694, 11509, 0.471699),
(6032694, 11513, 0.471699),
(6032694, 11514, 0.471699),
(6032694, 11526, 0.471699),
(6032694, 11527, 0.471699),
(6032694, 11528, 0.471699),
(6032694, 11529, 0.471699),
(6032694, 11531, 0.471699),
(6032694, 11532, 0.471699),
(6032694, 11533, 0.471699),
(6032694, 11534, 0.471699),
(6032694, 11536, 0.471699),
(6032694, 11545, 0.471699),
(6032694, 11546, 0.471699),
(6032694, 11548, 0.471699),
(6032694, 11549, 0.471699),
(6032694, 11550, 0.471699),
(6032694, 11551, 0.471699),
(6032694, 11552, 0.471699),
(6032694, 11553, 0.471699),
(6032694, 11554, 0.471699),
(6032694, 11555, 0.471699),
(6032694, 11556, 0.471699),
(6032694, 11558, 0.471699),
(6032694, 11559, 0.471699),
(6032694, 11560, 0.471699),
(6032694, 11561, 0.471699),
(6032694, 11562, 0.471699),
(6032694, 11563, 0.471699),
(6032694, 11564, 0.471699),
(6032694, 11565, 0.471699),
(6032694, 11566, 0.471699),
(6032694, 11567, 0.471699),
(6032694, 11568, 0.471699),
(6032694, 11569, 0.471699),
(6032694, 11570, 0.471699),
(6032694, 11571, 0.471699),
(6032694, 11572, 0.471699),
(6032694, 11573, 0.471699),
(6032694, 11574, 0.471699),
(6032694, 11575, 0.471699),
(6032694, 11576, 0.471699),
(6032694, 11577, 0.471699),
(6032694, 11578, 0.471699),
(6032694, 11579, 0.471699),
(6032694, 11580, 0.471699),
(6032694, 11581, 0.471699),
(6032694, 11582, 0.471699),
(6032694, 19601, 0.471699),
(6032694, 19604, 0.471699),
(6032694, 19605, 0.471699),
(6032694, 19610, 0.471699),
(6032694, 19636, 0.471699),
(6032694, 19637, 0.471699),
(6032694, 19638, 0.471699),
(6032694, 19639, 0.471699),
(6032694, 19640, 0.471699),
(6032694, 19641, 0.471699),
(6032694, 19652, 0.471699),
(6032694, 19660, 0.471699),
(6032694, 19663, 0.471699),
(6032694, 19667, 0.471699),
(6032694, 19668, 0.471699),
(6032694, 19675, 0.471699),
(6032694, 19678, 0.471699),
(6032694, 19679, 0.471699),
(6032694, 19682, 0.471699),
(6032694, 20613, 0.471699),
(6032694, 20614, 0.471699),
(6032694, 21601, 0.471699),
(6032694, 21602, 0.471699),
(6032694, 21604, 0.471699),
(6032694, 21610, 0.471699),
(6032694, 21630, 0.471699),
(6032694, 21635, 0.471699),
(6032694, 21638, 0.471699),
(6032694, 21641, 0.471699),
(6032694, 21642, 0.471699);

UPDATE `item_template` SET `RandomProperty` = 6032694 WHERE `entry` = 32694;

COMMIT;
