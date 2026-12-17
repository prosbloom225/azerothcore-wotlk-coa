-- Edrim's TBC and WotLK lists follow the Classic slot order. Only sell the start of each upgrade chain.
DELETE FROM `npc_vendor` WHERE `entry` BETWEEN 9416101 AND 9416116 OR `entry` BETWEEN 9416201 AND 9416216;
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`)
SELECT 9416000 + 100 * `expansion` + `gear_slot`,
    ROW_NUMBER() OVER (PARTITION BY `expansion`, `gear_slot` ORDER BY `base_item`), `base_item`, 0, 0,
    CASE `expansion` WHEN 1 THEN 12300 WHEN 2 THEN 12310 END +
    CASE
        WHEN `gear_slot` IN (4, 6, 11, 12, 14) THEN 1
        WHEN `gear_slot` IN (2, 15, 16) THEN 2
        WHEN `gear_slot` IN (1, 3, 5, 13) THEN 3
        WHEN `gear_slot` IN (7, 9, 10) THEN 4
        WHEN `gear_slot` = 8 THEN 5
    END
FROM (
    SELECT `t`.`expansion`, `t`.`base_item`,
        CASE
            WHEN `i`.`InventoryType` IN (5, 20) THEN 5
            WHEN `i`.`InventoryType` IN (13, 21) THEN 7
            WHEN `i`.`InventoryType` IN (14, 22, 23) THEN 9
            WHEN `i`.`InventoryType` IN (15, 25, 26, 28) THEN 10
            WHEN `i`.`InventoryType` = 1 THEN 1
            WHEN `i`.`InventoryType` = 2 THEN 2
            WHEN `i`.`InventoryType` = 3 THEN 3
            WHEN `i`.`InventoryType` = 16 THEN 4
            WHEN `i`.`InventoryType` = 9 THEN 6
            WHEN `i`.`InventoryType` = 17 THEN 8
            WHEN `i`.`InventoryType` = 10 THEN 11
            WHEN `i`.`InventoryType` = 6 THEN 12
            WHEN `i`.`InventoryType` = 7 THEN 13
            WHEN `i`.`InventoryType` = 8 THEN 14
            WHEN `i`.`InventoryType` = 11 THEN 15
            WHEN `i`.`InventoryType` = 12 THEN 16
        END AS `gear_slot`
    FROM `coa_mythic_tbc_item` `t`
    JOIN `item_template` `i` ON `i`.`entry` = `t`.`base_item`
    WHERE `t`.`key_level` = 1 AND `t`.`expansion` IN (1, 2)
) AS `gear`
WHERE `gear_slot` IS NOT NULL;
