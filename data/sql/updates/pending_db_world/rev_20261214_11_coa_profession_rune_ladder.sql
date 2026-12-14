-- Profession runes follow the raid difficulty ladder: Normal +5/+9/+14 item levels.
CREATE TEMPORARY TABLE `_coa_profession_rune_ladder` (
    `entry` INT UNSIGNED PRIMARY KEY,
    `ItemLevel` INT NOT NULL
) ENGINE=InnoDB;

DELETE FROM `_coa_profession_rune_ladder`;
INSERT INTO `_coa_profession_rune_ladder` VALUES
(7800165, 65), (7800168, 70), (7800172, 74), (7800175, 79),
(7800210, 71), (7800211, 76), (7800212, 80), (7800213, 85),
(7800220, 78), (7800221, 83), (7800222, 87), (7800223, 92),
(7800230, 88), (7800231, 93), (7800232, 97), (7800233, 102),
(7800240, 90), (7800241, 95), (7800242, 99), (7800243, 104);

UPDATE `item_template` AS `rune`
INNER JOIN `_coa_profession_rune_ladder` AS `ladder` ON `ladder`.`entry` = `rune`.`entry`
SET `rune`.`ItemLevel` = `ladder`.`ItemLevel`;

DROP TEMPORARY TABLE `_coa_profession_rune_ladder`;
