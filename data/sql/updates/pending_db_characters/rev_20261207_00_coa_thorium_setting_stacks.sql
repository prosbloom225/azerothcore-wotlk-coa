-- Thorium Settings applied before they stacked with enchantments also stored their socket in the permanent slot.
UPDATE `item_instance`
SET `enchantments` =
    CONCAT('0 0 0 ', SUBSTRING(`enchantments`, CHAR_LENGTH(SUBSTRING_INDEX(`enchantments`, ' ', 3)) + 2))
WHERE `enchantments` LIKE '3848 %'
  AND '3848' = SUBSTRING_INDEX(SUBSTRING_INDEX(`enchantments`, ' ', 19), ' ', -1);
