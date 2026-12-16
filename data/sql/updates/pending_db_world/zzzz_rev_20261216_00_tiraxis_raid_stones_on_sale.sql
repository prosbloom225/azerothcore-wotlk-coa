-- Tiraxis' Stones of Retreat list (900010) sells the four raid stones again, at 350 Bazaar Tokens, reversing
-- rev_20261122_03_tiraxis_raid_stones_off_sale under the same realm scope.
DELETE FROM `npc_vendor`
WHERE `entry` = 900010 AND `item` IN (1203466, 1203467, 1203468, 1203469)
  AND EXISTS (SELECT 1 FROM `coa_client_vanity_collection` WHERE `BazaarTokenCost` > 0);
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`)
SELECT 900010, 0, `n`.`item`, 0, 0, 3015
FROM (VALUES
  ROW(1203466),  -- Stone of Retreat: Zul'Gurub
  ROW(1203467),  -- Stone of Retreat: Blackrock Mountain
  ROW(1203468),  -- Stone of Retreat: Gates of Ahn'Qiraj
  ROW(1203469)   -- Stone of Retreat: Onyxia's Lair
) `n` (`item`)
WHERE EXISTS (SELECT 1 FROM `coa_client_vanity_collection` WHERE `BazaarTokenCost` > 0);
