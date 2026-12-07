-- C'Thun teleport NPC inside Temple of Ahn'Qiraj.

INSERT IGNORE INTO `creature_template` (`entry`, `name`, `subname`, `gossip_menu_id`, `minlevel`, `maxlevel`, `faction`, `npcflag`, `unit_class`, `unit_flags`, `type`, `AIName`, `ScriptName`)
VALUES (9002300, 'Ahn''Qiraj Teleporter', 'C''Thun', 902300, 80, 80, 35, 1, 1, 768, 7, '', 'npc_cthun_teleporter');

DELETE FROM `creature_template_model` WHERE `CreatureID` = 9002300;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`)
VALUES (9002300, 0, 10045, 1, 1);

DELETE FROM `npc_text` WHERE `ID` = 902300;
INSERT INTO `npc_text` (`ID`, `text0_0`, `text0_1`, `Probability0`)
VALUES (902300, 'The path to C''Thun is open.', 'The path to C''Thun is open.', 1);

DELETE FROM `gossip_menu` WHERE `MenuID` = 902300;
INSERT INTO `gossip_menu` (`MenuID`, `TextID`) VALUES (902300, 902300);

DELETE FROM `creature` WHERE `guid` IN (9002300, 12142451);
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnMask`, `phaseMask`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curhealth`, `curmana`, `MovementType`, `npcflag`, `unit_flags`, `dynamicflags`, `ScriptName`, `VerifiedBuild`, `CreateObject`, `Comment`)
VALUES (12142451, 9002300, 531, 0, 0, 1, 1, 0, -8231.35, 2027.96, 130.329, 5.39569, 300, 0, 0, 1, 0, 0, 0, 0, 0, '', NULL, 0, 'C''Thun Teleporter inside Temple of Ahn''Qiraj');
