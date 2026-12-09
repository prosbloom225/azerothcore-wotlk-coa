CREATE TABLE IF NOT EXISTS `coa_material_storage` (
    `account` INT UNSIGNED NOT NULL,
    `item` INT UNSIGNED NOT NULL,
    `count` INT UNSIGNED NOT NULL,
    PRIMARY KEY (`account`, `item`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
