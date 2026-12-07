START TRANSACTION;

UPDATE `spell_dbc`
SET `Description_Lang_enUS` =
    'Adds a prismatic socket to eligible gear. The socket stays alongside permanent enchantments and armor kits.'
WHERE `ID` = 8700101;

UPDATE `coa_client_spell_description` AS `description`
JOIN `spell_dbc` AS `spell` ON `spell`.`ID` = `description`.`ID`
SET `description`.`Description` = `spell`.`Description_Lang_enUS`
WHERE `description`.`ID` = 8700101;

COMMIT;
