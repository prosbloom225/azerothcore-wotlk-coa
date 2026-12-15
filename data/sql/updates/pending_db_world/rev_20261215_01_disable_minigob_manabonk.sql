-- Disable Minigob Manabonk in Dalaran without changing the shared Wintergrasp queue setting.
UPDATE `creature`
SET `spawnMask` = 0
WHERE `guid` = 44457 AND `id` = 32838 AND `map` = 571;
