-- Profession rune epics are scaled item records with a quality and an absolute item level.
SELECT IF(
    EXISTS(SELECT 1 FROM `information_schema`.`columns` WHERE `table_schema` = DATABASE()
        AND `table_name` = 'coa_scaled_item' AND `column_name` = 'quality'),
    'DO 0',
    'ALTER TABLE `coa_scaled_item` ADD COLUMN `quality` TINYINT UNSIGNED NOT NULL DEFAULT 0 AFTER `lift`') INTO @coa_scaled_item_sql;
PREPARE coa_scaled_item_statement FROM @coa_scaled_item_sql;
EXECUTE coa_scaled_item_statement;
DEALLOCATE PREPARE coa_scaled_item_statement;

SELECT IF(
    EXISTS(SELECT 1 FROM `information_schema`.`columns` WHERE `table_schema` = DATABASE()
        AND `table_name` = 'coa_scaled_item' AND `column_name` = 'item_level'),
    'DO 0',
    'ALTER TABLE `coa_scaled_item` ADD COLUMN `item_level` SMALLINT UNSIGNED NOT NULL DEFAULT 0 AFTER `quality`') INTO @coa_scaled_item_sql;
PREPARE coa_scaled_item_statement FROM @coa_scaled_item_sql;
EXECUTE coa_scaled_item_statement;
DEALLOCATE PREPARE coa_scaled_item_statement;

SELECT IF(
    EXISTS(SELECT 1 FROM `information_schema`.`statistics` WHERE `table_schema` = DATABASE()
        AND `table_name` = 'coa_scaled_item' AND `index_name` = 'base_lift'),
    'ALTER TABLE `coa_scaled_item` DROP INDEX `base_lift`',
    'DO 0') INTO @coa_scaled_item_sql;
PREPARE coa_scaled_item_statement FROM @coa_scaled_item_sql;
EXECUTE coa_scaled_item_statement;
DEALLOCATE PREPARE coa_scaled_item_statement;

SELECT IF(
    EXISTS(SELECT 1 FROM `information_schema`.`statistics` WHERE `table_schema` = DATABASE()
        AND `table_name` = 'coa_scaled_item' AND `index_name` = 'base_lift_quality_level'),
    'DO 0',
    'ALTER TABLE `coa_scaled_item` ADD UNIQUE KEY `base_lift_quality_level` (`base_entry`, `lift`, `quality`, `item_level`)') INTO @coa_scaled_item_sql;
PREPARE coa_scaled_item_statement FROM @coa_scaled_item_sql;
EXECUTE coa_scaled_item_statement;
DEALLOCATE PREPARE coa_scaled_item_statement;
