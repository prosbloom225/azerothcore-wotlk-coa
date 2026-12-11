UPDATE `item_template` AS `item`
INNER JOIN `coa_mythic_tbc_item` AS `reward` ON `reward`.`reward_item` = `item`.`entry`
SET `item`.`Flags` = `item`.`Flags` | 8
WHERE `item`.`description` LIKE '@Mythic %@'
  AND (`item`.`Flags` & 8) = 0;
