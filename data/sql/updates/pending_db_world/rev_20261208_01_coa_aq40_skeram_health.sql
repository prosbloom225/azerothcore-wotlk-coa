-- The Prophet Skeram (AQ40): halve health, HealthModifier 845 -> 422.5
UPDATE `creature_template` SET `HealthModifier` = 422.5 WHERE `entry` = 15263 AND `HealthModifier` = 845;
