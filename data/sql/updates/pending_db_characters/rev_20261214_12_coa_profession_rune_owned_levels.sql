-- Rune-upgraded items follow the raid difficulty ladder. Old levels shared by two runes take the higher target.
CREATE TEMPORARY TABLE `_coa_rune_owned_levels` (
    `old_level` INT UNSIGNED PRIMARY KEY,
    `new_level` INT UNSIGNED NOT NULL
) ENGINE=InnoDB;

DELETE FROM `_coa_rune_owned_levels`;
INSERT INTO `_coa_rune_owned_levels` VALUES
(65, 65), (68, 70), (71, 71), (72, 74), (75, 79), (78, 80), (82, 85), (86, 87),
(88, 88), (90, 92), (92, 93), (94, 95), (97, 97), (99, 99), (101, 102), (103, 104);

CREATE TEMPORARY TABLE `_coa_rune_owned_moves` (
    `entry` INT UNSIGNED PRIMARY KEY,
    `target` INT UNSIGNED NULL,
    `new_level` INT UNSIGNED NOT NULL
) ENGINE=InnoDB;

DELETE FROM `_coa_rune_owned_moves`;
INSERT INTO `_coa_rune_owned_moves` (`entry`, `target`, `new_level`)
SELECT `moving`.`entry`, `existing`.`entry`, `levels`.`new_level`
FROM `coa_scaled_item` AS `moving`
INNER JOIN `_coa_rune_owned_levels` AS `levels` ON `levels`.`old_level` = `moving`.`item_level`
LEFT JOIN `coa_scaled_item` AS `existing` ON `existing`.`base_entry` = `moving`.`base_entry`
    AND `existing`.`lift` = 0 AND `existing`.`quality` = `moving`.`quality`
    AND `existing`.`item_level` = `levels`.`new_level`
    AND `existing`.`item_level` NOT IN (68, 72, 75, 78, 82, 86, 90, 92, 94, 101, 103)
WHERE `moving`.`lift` = 0 AND `moving`.`quality` > 0 AND `levels`.`new_level` <> `levels`.`old_level`;

START TRANSACTION;

UPDATE `item_instance` AS `item`
INNER JOIN `_coa_rune_owned_moves` AS `move` ON `move`.`entry` = `item`.`itemEntry`
SET `item`.`itemEntry` = `move`.`target`
WHERE `move`.`target` IS NOT NULL;

DELETE `scaled` FROM `coa_scaled_item` AS `scaled`
INNER JOIN `_coa_rune_owned_moves` AS `move` ON `move`.`entry` = `scaled`.`entry`
WHERE `move`.`target` IS NOT NULL;

UPDATE `coa_scaled_item` AS `scaled`
INNER JOIN `_coa_rune_owned_moves` AS `move` ON `move`.`entry` = `scaled`.`entry`
SET `scaled`.`item_level` = `move`.`new_level` + 30000
WHERE `move`.`target` IS NULL;

UPDATE `coa_scaled_item` SET `item_level` = `item_level` - 30000 WHERE `item_level` > 30000;

COMMIT;

DROP TEMPORARY TABLE `_coa_rune_owned_moves`;
DROP TEMPORARY TABLE `_coa_rune_owned_levels`;
