-- Riding Tome: Expert Riding, Artisan Riding and Extraordinary Riding: required level 70 -> 60
UPDATE `item_template` SET `RequiredLevel` = 60 WHERE `entry` IN (3211009, 3211010, 1179243);
