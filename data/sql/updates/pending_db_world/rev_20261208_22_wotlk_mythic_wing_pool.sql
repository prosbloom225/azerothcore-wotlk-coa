CREATE TABLE IF NOT EXISTS `coa_mythic_wing_pool` (
    `lfg_id` INT UNSIGNED NOT NULL,
    `creature` INT UNSIGNED NOT NULL,
    `comment` VARCHAR(255) NOT NULL DEFAULT '',
    PRIMARY KEY (`lfg_id`, `creature`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DELETE FROM `coa_mythic_wing_pool` WHERE `lfg_id` = 3297;
INSERT INTO `coa_mythic_wing_pool` (`lfg_id`, `creature`, `comment`) VALUES
    (3297, 29266, 'The Violet Hold - Xevozz fills a prisoner encounter'),
    (3297, 29312, 'The Violet Hold - Lavanthor fills a prisoner encounter'),
    (3297, 29313, 'The Violet Hold - Ichoron fills a prisoner encounter'),
    (3297, 29314, 'The Violet Hold - Zuramat the Obliterator fills a prisoner encounter'),
    (3297, 29315, 'The Violet Hold - Erekem fills a prisoner encounter'),
    (3297, 29316, 'The Violet Hold - Moragg fills a prisoner encounter');
