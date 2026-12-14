CREATE TABLE IF NOT EXISTS `account_enchanting_rod` (
  `account_id` INT UNSIGNED NOT NULL,
  `rod_mask` INT UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (`account_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `character_enchanting_rod` (
  `guid` INT UNSIGNED NOT NULL,
  `rod_mask` INT UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (`guid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
