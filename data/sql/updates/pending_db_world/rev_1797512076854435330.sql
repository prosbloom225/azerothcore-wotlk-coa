-- Edrim Skysong beside the Stormwind Raid Registrar.
DELETE FROM `creature` WHERE `guid` = 9990502 AND `id` = 416000;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `phaseMask`, `position_x`, `position_y`, `position_z`,
    `orientation`, `spawntimesecs`, `curhealth`, `MovementType`)
VALUES (9990502, 416000, 0, 1, 1, -8830.794, 637.8868, 94.81025, 0.768465, 300, 66, 0);
