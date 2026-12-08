UPDATE `creature`
SET `spawnMask` = `spawnMask` | 4
WHERE `map` IN (574, 575, 576, 578, 595, 599, 600, 601, 602, 604, 608, 619, 632, 650, 658, 668) AND (`spawnMask` & 2) <> 0;

UPDATE `gameobject`
SET `spawnMask` = `spawnMask` | 4
WHERE `map` IN (574, 575, 576, 578, 595, 599, 600, 601, 602, 604, 608, 619, 632, 650, 658, 668) AND (`spawnMask` & 2) <> 0;
