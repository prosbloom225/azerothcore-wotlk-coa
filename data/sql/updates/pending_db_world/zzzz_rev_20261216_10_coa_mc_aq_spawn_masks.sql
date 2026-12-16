-- Heroic, Mythic and Ascended Molten Core, Ruins of Ahn'Qiraj and Temple of Ahn'Qiraj spawn nothing.
-- zzzz_rev_20261209_06_rexxar_spawns.sql re-inserts every Molten Core creature and gameobject with spawnMask 1,
-- and the replay of rev_20260930_99_ASC_northshire_revamp.sql narrows maps 509 and 531 to 1 after
-- rev_20261023_84_coa_classic_raid_spawn_masks.sql has run. This restore sorts after both.
UPDATE `creature` SET `spawnMask` = 15 WHERE `map` IN (409, 509, 531);
UPDATE `gameobject` SET `spawnMask` = 15 WHERE `map` IN (409, 509, 531);
