UPDATE `item_template`
SET `Flags` = `Flags` & ~8
WHERE `Flags` & 8 AND (`entry` BETWEEN 10400000 AND 10409999 OR `entry` BETWEEN 10420000 AND 10429999);

UPDATE `item_template` AS `reward`
JOIN `coa_mythic_tbc_item` AS `mapping` ON `mapping`.`reward_item` = `reward`.`entry`
SET `reward`.`Flags` = `reward`.`Flags` & ~8
WHERE `reward`.`Flags` & 8 AND `mapping`.`base_item` BETWEEN 10400000 AND 10429999;

UPDATE `item_template` AS `item`
JOIN `coa_dungeon_rescale_loot` AS `route`
    ON `route`.`source_item` = `item`.`entry` AND `route`.`target_item` = `item`.`entry`
SET `item`.`Flags` = `item`.`Flags` & ~8
WHERE `item`.`Flags` & 8 AND `route`.`difficulty` = 0
    AND `route`.`map_id` IN (574, 575, 576, 578, 595, 599, 600, 601, 602, 604, 608, 619, 632, 650, 658, 668);
