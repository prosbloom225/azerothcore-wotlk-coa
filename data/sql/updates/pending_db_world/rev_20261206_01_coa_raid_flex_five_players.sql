-- Flex raids scale from 5 players instead of 10: a 5-9 player Molten Core kill draws one random flex item.
DELETE FROM `coa_mc_item_count` WHERE `MinPlayers` = 5;
INSERT INTO `coa_mc_item_count` (`MinPlayers`, `ItemCount`) VALUES
(5, 1);
