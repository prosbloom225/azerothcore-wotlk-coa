-- Scaled item entries are realm-local registry ids; a copy carries each rune epic's base, item level and quality so the
-- target realm can map it to its own entry.
SELECT IF(
    EXISTS(SELECT 1 FROM `information_schema`.`columns` WHERE `table_schema` = DATABASE()
        AND `table_name` = 'coa_ptr_copy_request' AND `column_name` = 'scaled_items'),
    'DO 0',
    'ALTER TABLE `coa_ptr_copy_request` ADD COLUMN `scaled_items` TEXT NULL AFTER `dump`') INTO @coa_ptr_copy_sql;
PREPARE coa_ptr_copy_statement FROM @coa_ptr_copy_sql;
EXECUTE coa_ptr_copy_statement;
DEALLOCATE PREPARE coa_ptr_copy_statement;
