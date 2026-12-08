-- Manastorm ranked dungeon caches 1278059/1278064/1278073/1278082 also offer the Wrath keystone ranks.
-- Wrath rank N joins the same band as TBC rank N (pools 9003801-9003804, ranks 1-10/11-20/21-30/31-40),
-- 357 items per rank and 3570 per band. Module SQL 61 owns the Classic and TBC rows and keeps these.
DELETE FROM `reference_loot_template`
WHERE `Entry` IN (9003801, 9003802, 9003803, 9003804) AND `Comment` = 'MS WotLK ranked Mythic cache tier pool';
INSERT INTO `reference_loot_template`
    (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT
    CASE
        WHEN `mapping`.`key_level` BETWEEN 1 AND 10 THEN 9003801
        WHEN `mapping`.`key_level` BETWEEN 11 AND 20 THEN 9003802
        WHEN `mapping`.`key_level` BETWEEN 21 AND 30 THEN 9003803
        ELSE 9003804 END,
    `mapping`.`reward_item`, 0, 0, 0, 1, 1, 1, 1, 'MS WotLK ranked Mythic cache tier pool'
FROM `coa_mythic_tbc_item` AS `mapping`
JOIN `item_template` AS `base` ON `base`.`entry` = `mapping`.`base_item`
JOIN `item_template` AS `reward` ON `reward`.`entry` = `mapping`.`reward_item`
WHERE `mapping`.`base_item` BETWEEN 10400000 AND 10429999
    AND `mapping`.`key_level` BETWEEN 1 AND 40
    AND `base`.`class` IN (2, 4) AND `base`.`InventoryType` <> 0
    AND `reward`.`class` IN (2, 4) AND `reward`.`InventoryType` <> 0 AND `reward`.`RequiredLevel` <= 60;
