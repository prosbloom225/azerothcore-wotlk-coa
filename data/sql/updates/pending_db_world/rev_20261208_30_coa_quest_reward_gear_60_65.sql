-- Quest reward equipment of TBC and WotLK quests that still required level 68-80: item levels 60-65 and
-- required level 60 (common 60, solo uncommon 61, group uncommon 62, solo rare 63, group rare 64,
-- epic 65). Stats, armor, block, weapon damage and socket bonuses follow the item-level budget;
-- proc and on-use effects keep their values. Raid-tier rewards and WotLK dungeon quest rewards are
-- excluded. The ItemLevel guard keeps a rerun from scaling an item twice.

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 10,
    `stat_value3` = 9, `stat_value4` = 13, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 29320 AND `ItemLevel` = 115;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 12,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 29321 AND `ItemLevel` = 115;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 8,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 29322 AND `ItemLevel` = 115;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 15,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 29323 AND `ItemLevel` = 115;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 7,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 24.682,
    `dmg_max1` = 45.841, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 30787 AND `ItemLevel` = 115;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 75.279,
    `dmg_max1` = 121.021, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 30788 AND `ItemLevel` = 115;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 21,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 149.232,
    `dmg_max1` = 223.846, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 30789 AND `ItemLevel` = 115;

UPDATE `item_template` SET
    `ItemLevel` = 65, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 26, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 31113 AND `ItemLevel` = 124;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 56.533,
    `dmg_max1` = 79.367, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 31745 AND `ItemLevel` = 115;

UPDATE `item_template` SET
    `ItemLevel` = 65, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 17, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 31746 AND `ItemLevel` = 124;

UPDATE `item_template` SET
    `ItemLevel` = 65, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 31856 AND `ItemLevel` = 115;

UPDATE `item_template` SET
    `ItemLevel` = 65, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 31857 AND `ItemLevel` = 115;

UPDATE `item_template` SET
    `ItemLevel` = 65, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 32, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 31858 AND `ItemLevel` = 115;

UPDATE `item_template` SET
    `ItemLevel` = 65, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 32, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 31859 AND `ItemLevel` = 115;

UPDATE `item_template` SET
    `ItemLevel` = 65, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 27, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 20, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 32757 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 27, `stat_value2` = 31,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 48.03,
    `dmg_max1` = 67.427, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 35807 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 17,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 55.278,
    `dmg_max1` = 88.675, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 35808 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 4, `stat_value2` = 13,
    `stat_value3` = 60, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 16.97,
    `dmg_max1` = 31.515, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 35809 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 8,
    `stat_value3` = 61, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 25.276,
    `dmg_max1` = 46.937, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 35810 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 11,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 52.657,
    `dmg_max1` = 98.403, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 35811 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 34,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 116.949,
    `dmg_max1` = 163.841, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 35812 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 20,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35814 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 28, `stat_value2` = 8,
    `stat_value3` = 26, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35815 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 12,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 258, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35816 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 4,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 1193, `block` = 34, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 35817 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 15,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 146, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35818 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 15,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 156, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35820 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 6,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 201, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35821 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 12,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35822 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 4, `stat_value2` = 9,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 29.804,
    `dmg_max1` = 47.709, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 35823 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 7,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 36.096,
    `dmg_max1` = 58.028, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 35824 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 5,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 49.987,
    `dmg_max1` = 92.949, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 35826 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 2,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 47.004,
    `dmg_max1` = 87.524, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 35827 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 3, `stat_value2` = 7,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 51.006,
    `dmg_max1` = 95.101, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 35829 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 6,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 56.059,
    `dmg_max1` = 89.929, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 35830 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 10,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 148, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35832 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 20,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 204, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35833 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 5,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 183, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35834 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 12,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35835 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 7,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 35839 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 15,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 156, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35841 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 9,
    `stat_value3` = 39, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 292, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35842 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 15,
    `stat_value3` = 6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 277, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35843 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 21,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35844 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 6,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 37.201,
    `dmg_max1` = 69.549, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 35845 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 9,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 183, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35846 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 12,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35848 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 18,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 119.777,
    `dmg_max1` = 167.804, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 35849 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 10,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 55.278,
    `dmg_max1` = 88.675, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 35851 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 4,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 38.268,
    `dmg_max1` = 61.392, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 35852 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 52.706,
    `dmg_max1` = 98.494, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 35856 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 11,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 1193, `block` = 34, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 35857 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 11,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 35858 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 20,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 196, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35859 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 12,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 171, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35860 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 11,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 164, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35861 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 21,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35862 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 8,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 172, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35863 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 8,
    `stat_value3` = 39, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 204, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35864 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 10,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 1193, `block` = 34, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 35865 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 9,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35866 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 11,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 35867 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 8,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 220, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35868 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 12,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 239, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35869 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 23, `stat_value2` = 19,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 110.596,
    `dmg_max1` = 154.937, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 35870 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 20,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 196, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35871 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 12,
    `stat_value3` = 24, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 220, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35872 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 15,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 164, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35873 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 15,
    `stat_value3` = 18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 303, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35875 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 8,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 186, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35877 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 17,
    `stat_value3` = 40, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 258, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35878 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 8,
    `stat_value3` = 6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35879 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 15,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 134, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35880 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 11,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 35881 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 8,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 239, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35882 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 5,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 232, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35883 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 8,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 172, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35884 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 12,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35885 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 4,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 35886 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 3,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35887 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 15,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 110, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35888 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 4,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 35889 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 9,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 218, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35890 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 14,
    `stat_value3` = 18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 303, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35891 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 6,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 148, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35892 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 9,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 154, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35893 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 4, `stat_value2` = 11,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 129, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 35894 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 14,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 277, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35895 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 5,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 83, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 35896 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 8,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 35897 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 8,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 292, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35898 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 8,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35899 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 8,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 134, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35900 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 6,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 154, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35901 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 5,
    `stat_value3` = 3, `stat_value4` = 18, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 218, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35902 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 232, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35903 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 4,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 35904 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 8,
    `stat_value3` = 36, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35905 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 8,
    `stat_value3` = 29, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 201, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35909 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 8,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 35910 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 11,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 35911 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 11,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 35912 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 12,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 172, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35913 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 6,
    `stat_value3` = 29, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 186, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35914 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 15,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 201, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35915 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 13,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35916 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 6,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 146, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35917 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 8,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 204, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35918 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 8,
    `stat_value3` = 29, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 183, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35919 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 15,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 277, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35920 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 14,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 146, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35921 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 11,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 35922 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 8,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 129, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 35923 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 9,
    `stat_value3` = 2, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 35924 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 11,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 35925 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 10,
    `stat_value3` = 36, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 220, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35926 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 11,
    `stat_value3` = 40, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 292, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35927 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 20,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35928 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 207, `stat_value1` = 15, `stat_value2` = 5,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 110, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35929 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 9,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 171, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35930 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 12,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 258, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35931 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 9,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 35932 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 8,
    `stat_value3` = 41, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 239, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 35933 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 9,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 35934 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 35935 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 7,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 35936 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 35937 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 11,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 35938 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 36871 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 36872 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 36874 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 28,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 48.03,
    `dmg_max1` = 67.427, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 36878 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 55.283,
    `dmg_max1` = 88.683, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 36879 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 7,
    `stat_value3` = 60, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 16.97,
    `dmg_max1` = 31.515, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 36880 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 5,
    `stat_value3` = 63, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 25.276,
    `dmg_max1` = 46.937, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 36881 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 6,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 51.006,
    `dmg_max1` = 95.101, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 36882 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 14,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 116.539,
    `dmg_max1` = 163.27, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 36883 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 20,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 36884 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 8,
    `stat_value3` = 41, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 36885 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 12,
    `stat_value3` = 40, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 258, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 36886 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 15,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 277, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 36887 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 9,
    `stat_value3` = 39, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 220, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 36888 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 9,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 239, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 36937 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 19,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 36938 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 19,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 172, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 36939 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 6,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 36998 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 8,
    `stat_value3` = 24, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 292, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37002 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 12,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37004 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 18,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 196, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37005 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 14,
    `stat_value3` = 28, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 204, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37007 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 10,
    `stat_value3` = 26, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 218, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37008 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 6,
    `stat_value3` = 29, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37009 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 5,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 33.974,
    `dmg_max1` = 54.62, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 37014 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 4,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 55.859,
    `dmg_max1` = 103.892, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 37015 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 10,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 47.004,
    `dmg_max1` = 87.524, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 37016 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 11,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 29.804,
    `dmg_max1` = 47.709, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 37017 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 4, `stat_value2` = 6,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 52.706,
    `dmg_max1` = 98.494, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 37018 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 6,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 1193, `block` = 34, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 37019 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 12,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 53.153,
    `dmg_max1` = 85.263, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 37021 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 9,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 38.268,
    `dmg_max1` = 61.392, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 37022 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 3,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 50.977,
    `dmg_max1` = 95.048, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 37023 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 11,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 37024 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 27,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 107.306,
    `dmg_max1` = 150.641, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 37025 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 16,
    `stat_value3` = 63, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 45.923,
    `dmg_max1` = 73.207, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 37026 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 3,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 37.201,
    `dmg_max1` = 69.549, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 37028 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 36.096,
    `dmg_max1` = 58.028, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 37029 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 23, `stat_value2` = 9,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 113.787,
    `dmg_max1` = 159.414, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 37030 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 16,
    `stat_value3` = 65, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 45.923,
    `dmg_max1` = 73.207, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 37031 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 4, `stat_value2` = 18,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 61.736,
    `dmg_max1` = 98.827, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 37032 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 10,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 37033 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 8,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 33.971,
    `dmg_max1` = 54.615, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 37034 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 3, `stat_value2` = 18,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 38.268,
    `dmg_max1` = 61.392, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 37036 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 9,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 55.278,
    `dmg_max1` = 88.675, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 37039 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6,
    `stat_value3` = 61, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 25.276,
    `dmg_max1` = 46.937, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 37041 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 5,
    `stat_value3` = 60, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 20.362,
    `dmg_max1` = 37.82, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 37042 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 3,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 49.297,
    `dmg_max1` = 91.692, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 37044 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 13,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 110.629,
    `dmg_max1` = 154.984, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 37046 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 4, `stat_value2` = 7,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 41.037,
    `dmg_max1` = 76.674, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 37047 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 12,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 47.447,
    `dmg_max1` = 88.634, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 37049 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 12,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 113.753,
    `dmg_max1` = 159.367, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 37054 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 13,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 55.278,
    `dmg_max1` = 88.675, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 37072 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 231, `block` = 0, `dmg_min1` = 59.308,
    `dmg_max1` = 83.089, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 37073 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 12,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 37074 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 5,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 31.973,
    `dmg_max1` = 51.077, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 37075 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 5,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 33.971,
    `dmg_max1` = 54.615, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 37076 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 9,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 56.059,
    `dmg_max1` = 89.929, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 37077 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 3, `stat_value2` = 3,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 47.004,
    `dmg_max1` = 87.524, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 37078 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 31, `stat_value2` = 33,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 109.934,
    `dmg_max1` = 154.33, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 37080 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 3, `stat_value2` = 7,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 47.43,
    `dmg_max1` = 88.601, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 37122 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 20,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 196, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37203 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 28,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 172, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37204 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 6,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 146, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37205 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 4, `stat_value2` = 11,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37206 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 12,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 134, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37207 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 9,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 83, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37208 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 20,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37209 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 7,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 134, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37211 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 10,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 148, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37212 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 4, `stat_value2` = 6,
    `stat_value3` = 6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 83, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37213 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 21,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 172, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37214 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 9,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37215 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 14,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 148, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37223 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 15,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 110, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37224 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 20,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 196, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37226 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 9,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 146, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37227 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 8,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 83, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37228 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37231 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 30, `stat_value2` = 12,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37234 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 6,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 134, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37239 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 11,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 196, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37270 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 14,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 110, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37271 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 6,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 146, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37272 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 8,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37274 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 14,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 146, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37275 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 9,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 172, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37276 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 4, `stat_value2` = 9,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37277 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 11,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 110, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37280 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 10,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 148, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37282 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 16,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 172, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37283 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 5,
    `stat_value3` = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 156, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37319 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 6,
    `stat_value3` = 29, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 186, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37320 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 11,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37322 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 8,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 186, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37325 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 30, `stat_value2` = 8,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 220, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37351 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 17,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37352 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 12,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 204, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37353 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 8,
    `stat_value3` = 5, `stat_value4` = 28, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 171, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37354 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 14,
    `stat_value3` = 28, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37355 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 6,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37356 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 4, `stat_value2` = 6,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37357 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 6,
    `stat_value3` = 29, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 156, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37375 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 11,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37378 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 8,
    `stat_value3` = 40, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 220, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37380 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 11,
    `stat_value3` = 29, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 154, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37382 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 6,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37383 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 6,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 171, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37387 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 6,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 154, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37388 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 9,
    `stat_value3` = 39, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 204, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37391 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6,
    `stat_value3` = 29, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 186, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37392 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 15,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 156, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37393 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 6,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 154, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37394 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 14,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 156, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37396 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 5,
    `stat_value3` = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 186, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37399 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 8,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37402 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 9,
    `stat_value3` = 29, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 171, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37403 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 11,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 204, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37404 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 9,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 186, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37405 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 11,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 220, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37406 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 9,
    `stat_value3` = 36, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 239, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37414 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 8,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 292, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37415 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 10,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 183, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37417 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 14,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 258, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37418 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 15,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 218, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37419 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 12,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 164, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37421 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 4,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 129, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37422 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 12,
    `stat_value3` = 40, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 239, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37423 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 10,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 218, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37424 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 6,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 201, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37425 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 16,
    `stat_value3` = 39, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 258, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37426 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 11,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 164, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37427 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 6,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 129, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37428 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6,
    `stat_value3` = 29, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 183, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37429 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 8,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 164, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37434 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 7,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 129, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37435 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 183, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37436 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 20,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 292, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37437 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 11,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 183, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37439 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 11,
    `stat_value3` = 40, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 292, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37440 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 6,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 218, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37441 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 11,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 201, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37442 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 14,
    `stat_value3` = 28, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 239, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37443 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 15,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 201, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37446 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 17,
    `stat_value3` = 40, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 239, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37447 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 30,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 258, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37456 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 4, `stat_value2` = 6,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 129, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37458 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 6,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37471 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 12,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37475 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 30, `stat_value2` = 11,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37476 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 6,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 232, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37478 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 30, `stat_value2` = 8,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37479 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 11,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 303, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37480 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 11,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37481 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 21,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37482 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 8,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 303, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37483 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 6,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37484 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 4,
    `stat_value3` = 6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37486 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 14,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37487 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 11,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37505 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 6,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 232, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37506 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 8,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 277, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37507 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 8,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 277, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37508 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 15,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37509 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 9,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 232, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37512 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 8,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 303, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37513 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 4,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37514 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 15,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37515 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 8,
    `stat_value3` = 6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37516 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 6,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 277, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37517 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 5,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37518 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 30, `stat_value2` = 11,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 303, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37519 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 6,
    `stat_value3` = 4, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 1193, `block` = 34, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 37520 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 4,
    `stat_value3` = 34, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 1193, `block` = 34, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 37521 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 8,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37522 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 5,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37523 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 4,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37524 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 6,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37525 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 11,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37526 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 8,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37527 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 3,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37528 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 6,
    `stat_value3` = 5, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37529 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 8,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37530 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 14,
    `stat_value3` = 63, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 45.923,
    `dmg_max1` = 73.207, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 37535 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 15,
    `stat_value3` = 70, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 45.923,
    `dmg_max1` = 73.207, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 37537 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 6,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37541 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 4,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37543 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 6,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37545 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 6,
    `stat_value3` = 5, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37546 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 4, `stat_value2` = 18,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 53.158,
    `dmg_max1` = 85.271, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 37547 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 9,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37548 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37555 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37556 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37557 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37558 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37559 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37560 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37562 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 4,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37564 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 4,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37566 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101645,
    `spelltrigger_4` = 1
WHERE `entry` = 37573 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101645,
    `spelltrigger_4` = 1
WHERE `entry` = 37574 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101645,
    `spelltrigger_4` = 1
WHERE `entry` = 37575 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 19,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37936 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 206, `stat_value1` = 14, `stat_value2` = 8,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 110, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37937 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 16,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 196, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37938 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 8,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37939 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 11,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 146, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37940 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 9,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 148, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37941 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 14,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 134, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37942 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 8,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37943 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 16,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 196, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37944 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 15,
    `stat_value3` = 18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 172, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37945 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 11,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 110, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37947 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 11,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 146, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37948 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 8,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37949 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 4, `stat_value2` = 7,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 83, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37950 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 12,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 196, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37953 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 11,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 110, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37954 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 6,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 148, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37956 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 8,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 83, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37957 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 23, `stat_value2` = 10,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37958 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 23, `stat_value2` = 6,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 146, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37959 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 4, `stat_value2` = 9,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37960 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 8,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 172, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37961 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 9,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 134, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37962 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 11,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 148, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37963 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 6,
    `stat_value3` = 6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 83, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37964 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 13,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37965 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 5,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 83, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37966 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 20,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 196, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37968 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 6,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37969 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 8,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37970 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 6,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 110, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37971 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 14,
    `stat_value3` = 31, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37980 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 16,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 220, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37981 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 3,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37982 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 8,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 156, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37983 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 12,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 171, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37984 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 8,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 186, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37985 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 17,
    `stat_value3` = 28, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 204, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37986 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 7,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37987 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 5,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37988 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 14,
    `stat_value3` = 31, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 220, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37989 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 8,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 154, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37990 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 14,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37991 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 6,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37992 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 171, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37993 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 12,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 204, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 37995 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 15,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 156, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37996 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 11,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 171, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 37998 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 6,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 37999 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 9,
    `stat_value3` = 39, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38000 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 29,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 186, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38001 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 5,
    `stat_value3` = 6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38002 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 8,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 220, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38003 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 7,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 154, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38004 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 17,
    `stat_value3` = 6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38005 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 12,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 154, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38006 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 29, `stat_value2` = 8,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38007 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 8,
    `stat_value3` = 30, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 154, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38008 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 29,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 204, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38010 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 27, `stat_value2` = 13,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 220, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38011 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 8,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38012 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 6,
    `stat_value3` = 27, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 186, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38013 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 9,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 156, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38014 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 8,
    `stat_value3` = 25, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 258, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38023 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 15,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 201, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38024 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 11,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 183, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38025 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 7,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 129, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38026 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 14,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 239, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38027 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 6,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38028 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 15,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 183, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38029 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 12,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 292, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38030 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 16,
    `stat_value3` = 18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 258, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38031 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 5,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38032 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 9,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 292, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38033 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 9,
    `stat_value3` = 30, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 164, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38034 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 15,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 201, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38035 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 5,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38036 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 8,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 218, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38037 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 15,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 218, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38039 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 8,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 129, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38040 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 11,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 164, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38041 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 4,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38042 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 21,
    `stat_value3` = 31, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 258, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38043 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 16,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 218, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38044 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 11,
    `stat_value3` = 31, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 239, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38045 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 8,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 183, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38046 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 8,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 164, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38047 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 15,
    `stat_value3` = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 292, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38048 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 30, `stat_value2` = 8,
    `stat_value3` = 6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 164, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38049 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 11,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 201, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38051 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 8,
    `stat_value3` = 39, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 292, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38053 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 8,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 129, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38054 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 8,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 183, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38055 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 29, `stat_value2` = 8,
    `stat_value3` = 24, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 292, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38056 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 14,
    `stat_value3` = 28, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 239, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38057 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 9,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38068 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38070 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38071 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38072 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38073 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38080 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 28, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38081 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 8,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38084 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 11,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38085 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 12,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 303, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38086 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 8,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 232, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38087 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 11,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38088 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 9,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 277, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38092 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 6,
    `stat_value3` = 5, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38093 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 11,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 303, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38094 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 13,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38095 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 30, `stat_value2` = 8,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38096 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 15,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38097 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 5,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 232, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38100 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 16,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38101 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 8,
    `stat_value3` = 6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 232, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38102 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 14,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38103 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 8,
    `stat_value3` = 29, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 303, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38104 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 277, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38105 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 9,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38106 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 30, `stat_value2` = 11,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38107 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 11,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38108 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 11,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38109 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 8,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38110 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 6,
    `stat_value3` = 5, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38111 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 6,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 277, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38112 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 8,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38114 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 11,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38115 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 11,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38116 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 8,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38117 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 15,
    `stat_value3` = 6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 232, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38118 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 14,
    `stat_value3` = 65, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 45.923,
    `dmg_max1` = 73.207, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 38126 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 7,
    `stat_value3` = 65, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 25.275,
    `dmg_max1` = 46.938, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38127 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 29, `stat_value2` = 32,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 48.088,
    `dmg_max1` = 67.369, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 38128 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 16,
    `stat_value3` = 65, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 45.923,
    `dmg_max1` = 73.207, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 38129 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 9,
    `stat_value3` = 62, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 16.97,
    `dmg_max1` = 31.514, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38130 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 14,
    `stat_value3` = 65, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 45.923,
    `dmg_max1` = 73.207, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 38131 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 14,
    `stat_value3` = 65, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 45.923,
    `dmg_max1` = 73.207, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 38132 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 39, `stat_value2` = 24,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 57.706,
    `dmg_max1` = 80.842, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 38133 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 4,
    `stat_value3` = 64, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 16.97,
    `dmg_max1` = 31.514, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38134 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 5,
    `stat_value3` = 62, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 25.275,
    `dmg_max1` = 46.938, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38135 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 29, `stat_value2` = 16,
    `stat_value3` = 65, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 45.923,
    `dmg_max1` = 73.207, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 38137 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 5,
    `stat_value3` = 62, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 16.97,
    `dmg_max1` = 31.514, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38138 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 16,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 48.088,
    `dmg_max1` = 67.369, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 38141 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 5,
    `stat_value3` = 62, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 16.97,
    `dmg_max1` = 31.514, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38142 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 24, `stat_value2` = 14,
    `stat_value3` = 69, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 45.923,
    `dmg_max1` = 73.207, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 38143 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 19,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 53.221,
    `dmg_max1` = 85.195, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38146 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 24,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 110.627,
    `dmg_max1` = 154.986, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 38148 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 4,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 49.315,
    `dmg_max1` = 91.675, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 38150 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 8,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 29.804,
    `dmg_max1` = 47.709, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38151 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 13,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 36.1,
    `dmg_max1` = 58.032, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38152 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 9,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 51.815,
    `dmg_max1` = 82.942, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38153 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 5,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 57.481,
    `dmg_max1` = 92.009, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38154 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 4,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 36.097,
    `dmg_max1` = 58.027, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38155 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 39,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 120.075,
    `dmg_max1` = 168.218, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 38156 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 4, `stat_value2` = 14,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 59.407,
    `dmg_max1` = 110.632, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 38157 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 8,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 38.319,
    `dmg_max1` = 61.341, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38169 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 5,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 55.284,
    `dmg_max1` = 88.682, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38170 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 14,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 113.79,
    `dmg_max1` = 159.412, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 38171 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 3, `stat_value2` = 16,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 55.479,
    `dmg_max1` = 103.134, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 38172 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 8,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 31.848,
    `dmg_max1` = 51.202, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38173 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 16,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 34.021,
    `dmg_max1` = 54.573, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38174 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 8,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 55.284,
    `dmg_max1` = 88.682, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38176 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 8,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 55.53,
    `dmg_max1` = 103.23, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 38177 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 19,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 104.274,
    `dmg_max1` = 146.086, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 38178 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 24, `stat_value2` = 18,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 109.935,
    `dmg_max1` = 154.329, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 38181 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 6,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 57.481,
    `dmg_max1` = 92.009, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38187 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 16,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 30.225,
    `dmg_max1` = 48.383, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38188 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 13,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 38.319,
    `dmg_max1` = 61.341, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38189 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 9,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 27.638,
    `dmg_max1` = 44.339, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38190 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 18,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 38.319,
    `dmg_max1` = 61.341, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38191 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 61.324,
    `dmg_max1` = 114.447, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 38194 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 14,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 113.302,
    `dmg_max1` = 158.734, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 38195 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 12,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 55.279,
    `dmg_max1` = 88.674, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38196 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 19,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 104.274,
    `dmg_max1` = 146.086, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 38197 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 9,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 36.097,
    `dmg_max1` = 58.027, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38198 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 3, `stat_value2` = 8,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 61.799,
    `dmg_max1` = 114.769, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 38202 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 5,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 47.007,
    `dmg_max1` = 87.521, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 38206 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 4,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 52.957,
    `dmg_max1` = 98.386, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 38207 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 6,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 51.006,
    `dmg_max1` = 95.101, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 38208 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38212 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38213 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 12,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 38214 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 13,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 38217 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 13,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 38224 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 7,
    `stat_value3` = 9, `stat_value4` = 21, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38226 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 9,
    `stat_value3` = 13, `stat_value4` = 13, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38227 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 7,
    `stat_value3` = 10, `stat_value4` = 11, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38228 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 9,
    `stat_value3` = 14, `stat_value4` = 13, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38230 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 7,
    `stat_value3` = 10, `stat_value4` = 22, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38231 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 8,
    `stat_value3` = 11, `stat_value4` = 11, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38232 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 24,
    `stat_value3` = 12, `stat_value4` = 19, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 155.698,
    `dmg_max1` = 218.578, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 38237 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 10,
    `stat_value3` = 8, `stat_value4` = 15, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 86.592,
    `dmg_max1` = 138.902, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38238 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 25,
    `stat_value3` = 16, `stat_value4` = 14, `stat_value5` = 89, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 62.85,
    `dmg_max1` = 100.401, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 38239 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 16,
    `stat_value3` = 16, `stat_value4` = 23, `stat_value5` = 89, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 62.85,
    `dmg_max1` = 100.401, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 38240 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 5,
    `stat_value3` = 7, `stat_value4` = 11, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 81.797,
    `dmg_max1` = 152.564, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 38241 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 7,
    `stat_value3` = 10, `stat_value4` = 15, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 55.737,
    `dmg_max1` = 89.223, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 38242 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 9,
    `stat_value3` = 9, `stat_value4` = 11, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38250 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 9,
    `stat_value3` = 9, `stat_value4` = 21, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38251 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 9,
    `stat_value3` = 6, `stat_value4` = 14, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38252 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38257 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38258 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 40, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38259 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 5,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38284 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 12,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 38293 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101645,
    `spelltrigger_4` = 1
WHERE `entry` = 38295 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 27, `stat_value2` = 13,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 220, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38528 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 20,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 196, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38529 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 15,
    `stat_value3` = 18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 153, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38530 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 9,
    `stat_value3` = 16, `stat_value4` = 25, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 230, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38531 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 22,
    `stat_value3` = 30, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 215, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38532 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 15,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 291, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38533 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 10,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 222, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38534 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 10,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 181, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38535 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 11,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 117, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38536 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 15,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 210, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38537 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 14,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 181, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38540 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 20,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 343, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38541 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 14,
    `stat_value3` = 29, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 271, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38542 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 11,
    `stat_value3` = 28, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 231, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38543 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 10,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 83, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38710 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 14,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 148, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38711 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 12,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38712 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 13,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 146, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38713 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 10,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 110, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38714 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 14,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 134, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38715 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 18,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38716 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 18,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 172, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38717 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 14,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 146, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38718 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 27, `stat_value2` = 12,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 196, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38719 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 9,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 148, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38726 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 9,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 110, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38727 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 18,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 172, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38728 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 9,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 134, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38729 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 9,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 146, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38730 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 17,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 172, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38732 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 12,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 196, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38733 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 27,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38734 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 12,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 196, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38735 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 6,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 83, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38736 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 13,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 38737 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 5,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 83, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38739 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 14,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 148, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 38741 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 10,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38743 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 7,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38744 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 7,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38745 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 7,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38746 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 7,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38747 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 7,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38748 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 7,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38749 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 7,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38750 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 7,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38751 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 10,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38752 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 7,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38753 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 8,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38754 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 7,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 38755 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 6,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38756 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 7,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38757 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 10,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38758 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 8,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38759 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38760 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38761 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38762 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38763 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38764 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 38765 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 7,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 1193, `block` = 34, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 39010 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 7,
    `stat_value3` = 6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 1193, `block` = 34, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 39011 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 12,
    `stat_value3` = 27, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 156, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39013 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 14,
    `stat_value3` = 18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 186, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39015 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 18,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39016 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 14,
    `stat_value3` = 26, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 154, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39017 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 20,
    `stat_value3` = 18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 171, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39018 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 18,
    `stat_value3` = 36, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 220, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39019 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 18,
    `stat_value3` = 24, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 204, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39020 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 10,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39021 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 12,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 204, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39022 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 12,
    `stat_value3` = 36, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39023 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 6,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39025 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 14,
    `stat_value3` = 26, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 186, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39026 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 18,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 220, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39027 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 14,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 156, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39028 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 13,
    `stat_value3` = 18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 154, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39029 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 12,
    `stat_value3` = 24, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 220, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39030 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 13,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 171, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39031 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 18,
    `stat_value3` = 24, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39033 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 18,
    `stat_value3` = 36, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 204, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39034 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 13,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 171, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39035 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 13,
    `stat_value3` = 36, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39036 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 21,
    `stat_value3` = 5, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39038 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 7,
    `stat_value3` = 28, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 156, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39040 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 9,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 218, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39043 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 9,
    `stat_value3` = 27, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 201, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39044 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 12,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 258, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39045 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 9,
    `stat_value3` = 27, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 218, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39046 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 18,
    `stat_value3` = 36, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 258, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39047 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 27, `stat_value2` = 12,
    `stat_value3` = 24, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 292, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39048 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 18,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 239, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39049 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 14,
    `stat_value3` = 26, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 164, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39050 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 14,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 201, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39051 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 13,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 292, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39052 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 16,
    `stat_value3` = 35, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 239, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39053 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 13,
    `stat_value3` = 27, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 183, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39054 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 13,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 183, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39055 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 11,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 129, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39056 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 13,
    `stat_value3` = 35, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 239, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39057 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 12,
    `stat_value3` = 36, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 258, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39058 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 10,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 129, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39059 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 13,
    `stat_value3` = 18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 218, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39060 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 14,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 186, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39062 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 12,
    `stat_value3` = 35, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 292, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39064 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 12,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 164, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39065 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 11,
    `stat_value3` = 33, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 258, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39066 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 7,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 129, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39068 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 13,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 183, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39070 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 18,
    `stat_value3` = 18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39072 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 6,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 47.004,
    `dmg_max1` = 87.524, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 39073 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 7,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39074 AND `ItemLevel` = 138;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 14,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39075 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 18,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39076 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 19,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 303, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39077 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 14,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39078 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 7,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39079 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 9,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 232, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39080 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 12,
    `stat_value3` = 18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 303, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39081 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 9,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 277, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39082 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 12,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39089 AND `ItemLevel` = 155;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 12,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39090 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 9,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 277, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39091 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 19,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 303, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39092 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 17,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39093 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 8,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39094 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 14,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 232, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39095 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 19,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39096 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 9,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39097 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 8,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39098 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 11,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39099 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 6,
    `stat_value3` = 6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39100 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 7,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39102 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39104 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 10,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39105 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 11,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 303, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39108 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 39,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 48.088,
    `dmg_max1` = 67.37, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 39109 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 19,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 46.485,
    `dmg_max1` = 65.124, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 39110 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 15,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 57.478,
    `dmg_max1` = 92.012, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 39112 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 8,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 49.592,
    `dmg_max1` = 79.551, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 39113 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 39,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 85.215,
    `dmg_max1` = 119.625, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 39114 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 14,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 116.913,
    `dmg_max1` = 163.794, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 39115 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 15,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 110.628,
    `dmg_max1` = 154.984, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 39116 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 14,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 116.54,
    `dmg_max1` = 163.268, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 39117 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 12,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 39118 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 4,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 51.05,
    `dmg_max1` = 95.111, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 39119 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 15,
    `stat_value3` = 70, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 45.985,
    `dmg_max1` = 73.145, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 39120 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 14,
    `stat_value3` = 73, `stat_value4` = 17, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 44.277,
    `dmg_max1` = 70.881, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 39121 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 7,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 39124 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 16,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 29.688,
    `dmg_max1` = 47.825, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 39125 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 6,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 33.973,
    `dmg_max1` = 54.613, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 39127 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 8,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 55.35,
    `dmg_max1` = 88.603, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 39128 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 9,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 38.219,
    `dmg_max1` = 61.441, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 39129 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 38.268,
    `dmg_max1` = 61.392, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 39130 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 6,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 54.466,
    `dmg_max1` = 101.629, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 39131 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 9,
    `stat_value3` = 61, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 18.531,
    `dmg_max1` = 34.415, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 39132 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 5,
    `stat_value3` = 64, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 16.97,
    `dmg_max1` = 31.515, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 39133 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 4, `stat_value2` = 4,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 52.75,
    `dmg_max1` = 98.395, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 39134 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 4,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 49.21,
    `dmg_max1` = 91.859, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 39135 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 6,
    `stat_value3` = 5, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 55.278,
    `dmg_max1` = 88.675, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 39136 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 4, `stat_value2` = 4,
    `stat_value3` = 4, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 47.218,
    `dmg_max1` = 87.998, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 39138 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 13,
    `stat_value3` = 61, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 25.274,
    `dmg_max1` = 46.938, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 39142 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 5,
    `stat_value3` = 62, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 25.275,
    `dmg_max1` = 46.938, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 39143 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 4, `stat_value2` = 6,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 55.283,
    `dmg_max1` = 88.683, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 39144 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 17,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 387, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39168 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 11,
    `stat_value3` = 33, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 305, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39169 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 15,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 204, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39170 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 11,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 261, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39171 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 24, `stat_value2` = 11,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 387, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39172 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 8,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 1670, `block` = 48, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 39173 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 24,
    `stat_value3` = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 449, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39174 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 34, `stat_value2` = 15,
    `stat_value3` = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 449, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39175 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 21,
    `stat_value3` = 27, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 236, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39176 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 20,
    `stat_value3` = 46, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 302, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39177 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 14,
    `stat_value3` = 45, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 354, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39178 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 10,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 325, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39179 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 26, `stat_value2` = 11,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 325, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39180 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 16,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 207, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39181 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 11,
    `stat_value3` = 33, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 257, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39182 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 14,
    `stat_value3` = 33, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 219, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39183 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 13,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 146, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39323 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 9,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 148, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39330 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 14,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 110, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39331 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 11,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 83, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39332 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 13,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 134, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39333 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 11,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 172, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39335 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 83, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39336 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 11,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 196, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39337 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 11,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39346 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 8,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 148, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39347 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 18,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 172, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39348 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 9,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 110, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39363 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 17,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 196, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39365 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 8,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 146, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39366 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 13,
    `stat_value3` = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39367 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 10,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 134, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39368 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 11,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 146, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39372 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 10,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39373 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 12,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 171, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39374 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 13,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 186, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39375 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 6,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39376 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 14,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 154, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39377 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 8,
    `stat_value3` = 29, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 156, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39378 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 19,
    `stat_value3` = 32, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 220, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39380 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 11,
    `stat_value3` = 29, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 171, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39383 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 10,
    `stat_value3` = 31, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 204, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39385 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 12,
    `stat_value3` = 36, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39387 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 9,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 186, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39400 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 7,
    `stat_value3` = 18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 154, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39402 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 7,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39406 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 12,
    `stat_value3` = 24, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 220, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39411 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 8,
    `stat_value3` = 27, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 171, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39412 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 11,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 220, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39413 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 9,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 156, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39414 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 11,
    `stat_value3` = 25, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 239, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39428 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 8,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 218, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39429 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 6,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 129, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39430 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 13,
    `stat_value3` = 36, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 292, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39431 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 12,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 164, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39432 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 13,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 292, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39433 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 18,
    `stat_value3` = 37, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 258, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39435 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 16,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 239, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39436 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 12,
    `stat_value3` = 18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 164, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39437 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 11,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 183, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39438 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 7,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 201, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39439 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 13,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 201, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39441 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 13,
    `stat_value3` = 28, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 164, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39442 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 7,
    `stat_value3` = 29, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 183, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39443 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 10,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 183, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39444 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 7,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 129, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39445 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 9,
    `stat_value3` = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 218, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39446 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 18,
    `stat_value3` = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 303, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39448 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 8,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39449 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 10,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 277, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39450 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 14,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 277, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39451 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 7,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39452 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 13,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39453 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 10,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 232, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39454 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 13,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39455 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 13,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39457 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 110, `stat_value1` = 14, `stat_value2` = 10,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39458 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 6,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 232, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39459 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 13,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39461 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 16,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39462 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 10,
    `stat_value3` = 24, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39463 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 5,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39464 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 12,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39465 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 8,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39466 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 10,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39471 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 7,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39474 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 9,
    `stat_value3` = 10, `stat_value4` = 14, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39475 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 11,
    `stat_value3` = 11, `stat_value4` = 17, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 125, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39478 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 8,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39479 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 10,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39480 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 10,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39481 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 12,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39482 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 9,
    `stat_value3` = 7, `stat_value4` = 15, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39483 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 10,
    `stat_value3` = 9, `stat_value4` = 19, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39484 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 4,
    `stat_value3` = 9, `stat_value4` = 9, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39485 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 5,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 70.321,
    `dmg_max1` = 130.649, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 39486 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 4,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 67.741,
    `dmg_max1` = 126.228, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 39487 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 5,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 88.928,
    `dmg_max1` = 165.413, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 39488 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 6,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 82.034,
    `dmg_max1` = 152.815, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 39490 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 11,
    `stat_value3` = 27, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 303, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39503 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 13,
    `stat_value3` = 27, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39508 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 699933, `stat_value1` = 11, `stat_value2` = 7,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39652 AND `ItemLevel` = 171;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 79, `stat_value1` = 9, `stat_value2` = 8,
    `stat_value3` = 8, `stat_value4` = 9, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39653 AND `ItemLevel` = 171;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 72, `stat_value1` = 8, `stat_value2` = 16,
    `stat_value3` = 5, `stat_value4` = 6, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39655 AND `ItemLevel` = 171;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 5,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39672 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 8,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39673 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 7,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39674 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 6,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39675 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 18,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39770 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 16,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 172, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39771 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 83, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39772 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 10,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 146, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39773 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 14,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 134, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39775 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 9,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 218, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39776 AND `ItemLevel` = 154;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 6,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39777 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 18,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39778 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 10,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 110, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39779 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 13,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 164, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39780 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 10,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 196, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39781 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 10,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39782 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 16,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 183, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39783 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 35,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 46.485,
    `dmg_max1` = 65.124, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 39784 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 27, `stat_value2` = 13,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 196, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39785 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 11,
    `stat_value3` = 6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39786 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 11,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 148, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39787 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 11,
    `stat_value3` = 31, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 258, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39788 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 11,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 146, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39789 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 12,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 232, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39790 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 7,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 83, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39791 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 5,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39792 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 12,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39793 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 11,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 148, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39794 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 11,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39795 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 12,
    `stat_value3` = 26, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 201, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39796 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 13,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39797 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 15,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 112, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39798 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 15,
    `stat_value3` = 26, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 292, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39799 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 16,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 172, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39800 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 12,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39801 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 38, `stat_value2` = 16,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 106.829,
    `dmg_max1` = 149.662, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 39802 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 9,
    `stat_value3` = 26, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 183, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39803 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 8,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 110, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39804 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 11,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39805 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 9,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 55.279,
    `dmg_max1` = 88.674, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 39806 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 8,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39807 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 20,
    `stat_value3` = 65, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 44.451,
    `dmg_max1` = 70.708, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 39808 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 7,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 134, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39809 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 7,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 110, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39810 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39811 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 11,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 172, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39812 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 8,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 134, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39814 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 9,
    `stat_value3` = 24, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 258, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39815 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 9,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39816 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 8,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 277, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39817 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 5,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 26.271,
    `dmg_max1` = 49.259, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 39818 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 7,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 31.892,
    `dmg_max1` = 51.158, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 39820 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39821 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 10,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 36.144,
    `dmg_max1` = 57.98, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 39822 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 7,
    `stat_value3` = 62, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 25.273,
    `dmg_max1` = 46.94, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 39823 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 17,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 113.756,
    `dmg_max1` = 159.364, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 39824 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 7,
    `stat_value3` = 18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 164, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39825 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 15,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 36.144,
    `dmg_max1` = 57.98, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 39826 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 4,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 39827 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 52.767,
    `dmg_max1` = 98.378, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 39829 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 12,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 58.29,
    `dmg_max1` = 93.312, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 39830 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 5,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39831 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 11,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 171, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39833 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 8,
    `stat_value3` = 39, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39834 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 12,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 204, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39835 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 8,
    `stat_value3` = 18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 186, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39836 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 8,
    `stat_value3` = 28, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 156, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39837 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 8,
    `stat_value3` = 27, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 154, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39838 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 12,
    `stat_value3` = 26, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 218, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39839 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 5,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39840 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 9,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39841 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 8,
    `stat_value3` = 29, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 171, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39842 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 9,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39843 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 8,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 1193, `block` = 34, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 39844 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 20,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 232, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39845 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 13,
    `stat_value3` = 36, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 239, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39846 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 12,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39847 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 7,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39848 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 9,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39849 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 7,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 129, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39850 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 11,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 303, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39851 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 7,
    `stat_value3` = 62, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 16.97,
    `dmg_max1` = 31.515, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 39852 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 27, `stat_value2` = 14,
    `stat_value3` = 70, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 44.335,
    `dmg_max1` = 70.824, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 39853 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 13,
    `stat_value3` = 36, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 292, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39854 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 6,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 232, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39855 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 11,
    `stat_value3` = 38, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 220, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39856 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 10,
    `stat_value3` = 26, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 164, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39857 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 6,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39858 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 12,
    `stat_value3` = 25, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 204, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39859 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 6,
    `stat_value3` = 5, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39860 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 13,
    `stat_value3` = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 220, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39861 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 29, `stat_value2` = 13,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39862 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 11,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39863 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 14,
    `stat_value3` = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 154, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39864 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 8,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 53.152,
    `dmg_max1` = 85.265, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 39865 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 13,
    `stat_value3` = 18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 183, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39866 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 8,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 156, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39867 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 12,
    `stat_value3` = 33, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 204, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39868 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 7,
    `stat_value3` = 18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39869 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 8,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39870 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 9,
    `stat_value3` = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 171, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39871 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 14,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 239, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39872 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 19,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 220, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39873 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 15,
    `stat_value3` = 6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 1193, `block` = 34, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 39874 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 8,
    `stat_value3` = 27, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 218, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39875 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6,
    `stat_value3` = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 154, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39876 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 9,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39877 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 8,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 129, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39880 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 12,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 186, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39881 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 12,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 303, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39882 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 8,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 156, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39886 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 11,
    `stat_value3` = 38, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 258, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39887 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 16,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 277, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 39888 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 39889 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 9,
    `stat_value3` = 24, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39890 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 9,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 303, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39891 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 11,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 39893 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 18,
    `stat_value3` = 20, `stat_value4` = 21, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 212, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 40290 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 14,
    `stat_value3` = 18, `stat_value4` = 37, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 272, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 40291 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 17,
    `stat_value3` = 5, `stat_value4` = 16, `stat_value5` = 32, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 319, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 40292 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 24,
    `stat_value3` = 16, `stat_value4` = 14, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 404, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 40293 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 28, `stat_value2` = 9,
    `stat_value3` = 17, `stat_value4` = 14, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 404, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 40295 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 9,
    `stat_value3` = 11, `stat_value4` = 11, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 125, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 40353 AND `ItemLevel` = 162;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 40354 AND `ItemLevel` = 115;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 120.26,
    `dmg_max1` = 193.322, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 41755 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 11,
    `stat_value3` = 25, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 196, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 41760 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 6,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 41761 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 9,
    `stat_value3` = 26, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 201, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 41762 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 17,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 41763 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 19,
    `stat_value3` = 28, `stat_value4` = 16, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 138.565,
    `dmg_max1` = 194.124, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 41815 AND `ItemLevel` = 175;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 29, `stat_value2` = 19,
    `stat_value3` = 9, `stat_value4` = 15, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 151.556,
    `dmg_max1` = 212.323, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 41816 AND `ItemLevel` = 175;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 15,
    `stat_value3` = 21, `stat_value4` = 20, `stat_value5` = 89, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 65.03,
    `dmg_max1` = 103.663, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 41821 AND `ItemLevel` = 175;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 10,
    `stat_value3` = 92, `stat_value4` = 6, `stat_value5` = 7, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 36.765,
    `dmg_max1` = 68.272, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 41822 AND `ItemLevel` = 175;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 17,
    `stat_value3` = 6, `stat_value4` = 8, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 86.711,
    `dmg_max1` = 138.802, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 41824 AND `ItemLevel` = 175;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 9,
    `stat_value3` = 6, `stat_value4` = 8, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 55.593,
    `dmg_max1` = 89.367, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 41825 AND `ItemLevel` = 175;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 14,
    `stat_value3` = 14, `stat_value4` = 17, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 200, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 41826 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 19,
    `stat_value3` = 37, `stat_value4` = 13, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 272, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 41829 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 8,
    `stat_value3` = 10, `stat_value4` = 21, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 172, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 41844 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 14,
    `stat_value3` = 9, `stat_value4` = 17, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 374, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 41845 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 19,
    `stat_value3` = 28, `stat_value4` = 9, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 497, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 41846 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 19,
    `stat_value3` = 23, `stat_value4` = 14, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 269, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 41890 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 11,
    `stat_value3` = 19, `stat_value4` = 39, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 344, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 41891 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 21,
    `stat_value3` = 14, `stat_value4` = 33, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 401, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 41905 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 25,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 511, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 41932 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 14,
    `stat_value3` = 29, `stat_value4` = 11, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 68.094,
    `dmg_max1` = 95.399, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 41987 AND `ItemLevel` = 175;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 10,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 110, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42785 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 7,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 53.151,
    `dmg_max1` = 85.265, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 42786 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 8,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 83, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 42787 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 12,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 110, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42788 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 10,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 134, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42789 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 9,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 148, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42790 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 8,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 42791 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 10, `stat_value2` = 14,
    `stat_value3` = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 196, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 42792 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 8,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 42793 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 33,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 49.691,
    `dmg_max1` = 69.615, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 42794 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 699975, `stat_value1` = 10, `stat_value2` = 8,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 172, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 42795 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 8,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 42796 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 8,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 171, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42798 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 16,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 113.302,
    `dmg_max1` = 158.734, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 42799 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 10,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 186, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42800 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 9,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 42801 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 10,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 154, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42802 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 9, `stat_value2` = 16,
    `stat_value3` = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 42803 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 10,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 171, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42804 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 30,
    `stat_value3` = 6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 186, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42805 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 9,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 42806 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 8,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 55.278,
    `dmg_max1` = 88.675, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 42807 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 12,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 42808 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 13,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 6, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 156, `block` = 0, `spellid_5` = 101625,
    `spelltrigger_5` = 1
WHERE `entry` = 42809 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 699975, `stat_value1` = 10, `stat_value2` = 11,
    `stat_value3` = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 239, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 42810 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 8,
    `stat_value3` = 62, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 20.363,
    `dmg_max1` = 37.819, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 42811 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 6,
    `stat_value3` = 23, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 42812 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 1563, `stat_value1` = 15, `stat_value2` = 8,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 292, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 42813 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 8,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 164, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42814 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 9,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 201, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42815 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 10,
    `stat_value3` = 6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 129, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 42816 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 74, `stat_value1` = 17, `stat_value2` = 11,
    `stat_value3` = 29, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 258, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 42817 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 12,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 164, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42818 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 7,
    `stat_value3` = 64, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 27.574,
    `dmg_max1` = 51.204, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 42819 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 6,
    `stat_value3` = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 218, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42820 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 14,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 164, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42821 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 4,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 45.686,
    `dmg_max1` = 85.354, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 42822 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 34.064,
    `dmg_max1` = 54.53, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 42823 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 16,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 107.434,
    `dmg_max1` = 150.512, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 42824 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 8,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 42825 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 10,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42826 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 72, `stat_value1` = 21, `stat_value2` = 10,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 42827 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 11,
    `stat_value3` = 10, `stat_value4` = 65, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 36.692,
    `dmg_max1` = 58.612, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 42828 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 11, `stat_value2` = 7,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 303, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 42829 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 11,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 42830 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 8,
    `stat_value3` = 62, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 18.1,
    `dmg_max1` = 33.617, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 42831 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 68, `stat_value1` = 14, `stat_value2` = 16,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 42832 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 10,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42833 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 15,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 277, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42834 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 10,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 232, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42835 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 8,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42836 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 2886, `stat_value1` = 10, `stat_value2` = 16,
    `stat_value3` = 18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 172, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 42841 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 10,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 146, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42842 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 18, `stat_value2` = 8,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 42843 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 10,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 42845 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 14,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 134, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42846 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 8,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 148, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42847 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 7,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 38.268,
    `dmg_max1` = 61.392, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 42848 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 82, `stat_value1` = 11, `stat_value2` = 9,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 196, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 42849 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 79, `stat_value1` = 10, `stat_value2` = 14,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 42850 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 19,
    `stat_value3` = 65, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 45.866,
    `dmg_max1` = 73.263, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 42857 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 4,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 49.182,
    `dmg_max1` = 91.807, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 42858 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 28, `stat_value2` = 17,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 104.306,
    `dmg_max1` = 146.129, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 42859 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 1193, `block` = 34, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 42860 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 14,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 29.804,
    `dmg_max1` = 47.709, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 42861 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 8,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 53.902,
    `dmg_max1` = 86.47, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 42862 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 4,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 39.746,
    `dmg_max1` = 74.121, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 42863 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 7,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 42864 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 8,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 42865 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 9,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 156, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42866 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 74, `stat_value1` = 24, `stat_value2` = 8,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 220, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 42867 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 6,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 53.156,
    `dmg_max1` = 85.273, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 42868 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 23,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 186, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42869 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 82, `stat_value1` = 7, `stat_value2` = 16,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 42870 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 9,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 42871 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 2886, `stat_value1` = 16, `stat_value2` = 17,
    `stat_value3` = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 204, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 42872 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 29, `stat_value2` = 7,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 171, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42874 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 7,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 277, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42876 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 79, `stat_value1` = 10, `stat_value2` = 8,
    `stat_value3` = 20, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 42877 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 68, `stat_value1` = 11, `stat_value2` = 16,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 303, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 42878 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 72, `stat_value1` = 21, `stat_value2` = 14,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 303, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 42879 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 8,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 232, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42880 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 206, `stat_value1` = 11, `stat_value2` = 9,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 42881 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 15,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42882 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 8,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42883 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 10,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42884 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 23,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 218, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42887 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 5,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 129, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 42888 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 9,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 164, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42889 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 8, `stat_value2` = 8,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 258, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 42890 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 10,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 201, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42891 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 11,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 129, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 42892 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 12,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 218, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 42893 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 74, `stat_value1` = 16, `stat_value2` = 14,
    `stat_value3` = 18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 239, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 42895 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 14, `stat_value2` = 9,
    `stat_value3` = 33, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 292, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 42896 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 23, `stat_value2` = 12,
    `stat_value3` = 16, `stat_value4` = 23, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 236, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43160 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 25,
    `stat_value3` = 13, `stat_value4` = 22, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 302, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43161 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 17,
    `stat_value3` = 16, `stat_value4` = 26, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 354, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43162 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 19,
    `stat_value3` = 19, `stat_value4` = 22, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 449, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43163 AND `ItemLevel` = 158;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 7,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 79.378,
    `dmg_max1` = 147.637, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 43185 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 5,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 70.457,
    `dmg_max1` = 131.334, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 43186 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 6,
    `stat_value3` = 6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 74.614,
    `dmg_max1` = 138.885, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 43187 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 4,
    `stat_value3` = 4, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 55.84,
    `dmg_max1` = 104.284, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 43188 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 7,
    `stat_value3` = 10, `stat_value4` = 12, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43189 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 16,
    `stat_value3` = 4, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43190 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 8,
    `stat_value3` = 21, `stat_value4` = 8, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43191 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 10,
    `stat_value3` = 8, `stat_value4` = 12, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43192 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 19,
    `stat_value3` = 20, `stat_value4` = 19, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 230, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43200 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 16,
    `stat_value3` = 23, `stat_value4` = 13, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 294, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43201 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 18,
    `stat_value3` = 26, `stat_value4` = 16, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 345, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43202 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 28, `stat_value2` = 19,
    `stat_value3` = 14, `stat_value4` = 11, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 436, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43203 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 699975, `stat_value1` = 12, `stat_value2` = 10,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 196, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43204 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 11,
    `stat_value3` = 19, `stat_value4` = 14, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 200, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43210 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 15,
    `stat_value3` = 25, `stat_value4` = 13, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 211, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43211 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 8,
    `stat_value3` = 15, `stat_value4` = 17, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 248, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43212 AND `ItemLevel` = 187;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 14,
    `stat_value3` = 9, `stat_value4` = 9, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 313, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43213 AND `ItemLevel` = 187;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 4,
    `stat_value3` = 4, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 52.914,
    `dmg_max1` = 98.429, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 43828 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 28, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43829 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 12,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 218, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43830 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 17,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43831 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 14,
    `stat_value3` = 33, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 116.539,
    `dmg_max1` = 163.269, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 43832 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 6,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 55.278,
    `dmg_max1` = 88.675, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 43833 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 82, `stat_value1` = 13, `stat_value2` = 16,
    `stat_value3` = 65, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 45.866,
    `dmg_max1` = 73.263, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 43834 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 5,
    `stat_value3` = 64, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 27.574,
    `dmg_max1` = 51.204, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 43835 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43836 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43837 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43838 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 206, `stat_value1` = 11, `stat_value2` = 9,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 134, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43839 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 23, `stat_value2` = 13,
    `stat_value3` = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 204, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43840 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 2886, `stat_value1` = 8, `stat_value2` = 5,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 164, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43841 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 10,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 232, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43842 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 1193, `block` = 34, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 43843 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 72, `stat_value1` = 9, `stat_value2` = 9,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 277, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43844 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 14,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43845 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 16,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 303, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43846 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 11,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 232, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43847 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 8,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43849 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 12,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 83, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43855 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 2886, `stat_value1` = 6, `stat_value2` = 16,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 148, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43856 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 9,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 134, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43857 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 72, `stat_value1` = 15, `stat_value2` = 16,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 46.429,
    `dmg_max1` = 65.18, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 43858 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 18,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43859 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 6,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43861 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 2886, `stat_value1` = 10, `stat_value2` = 6,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 146, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43862 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 18,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 172, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43863 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 9,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 110, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43866 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 2886, `stat_value1` = 10, `stat_value2` = 6,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 146, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43872 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 4, `stat_value2` = 5,
    `stat_value3` = 5, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 59.528,
    `dmg_max1` = 110.733, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 43873 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 8,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43874 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 74, `stat_value1` = 4, `stat_value2` = 4,
    `stat_value3` = 6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 55.278,
    `dmg_max1` = 88.675, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 43875 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 5, `stat_value2` = 5,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43877 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 79, `stat_value1` = 8, `stat_value2` = 10,
    `stat_value3` = 6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 83, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43879 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 4, `stat_value2` = 5,
    `stat_value3` = 4, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 52.914,
    `dmg_max1` = 98.429, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 43880 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 11,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 196, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43881 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 12,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43882 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 10,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 110.065,
    `dmg_max1` = 154.198, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 43883 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 72, `stat_value1` = 8, `stat_value2` = 8,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43884 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 8,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 110.627,
    `dmg_max1` = 154.986, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 43885 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 74, `stat_value1` = 4, `stat_value2` = 3,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 55.283,
    `dmg_max1` = 88.683, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 43888 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 7,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43889 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 3,
    `stat_value3` = 4, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 53.151,
    `dmg_max1` = 85.265, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 43890 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 20,
    `stat_value3` = 28, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43891 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 8, `stat_value2` = 15,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 154, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43892 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 3, `stat_value2` = 7,
    `stat_value3` = 4, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 52.914,
    `dmg_max1` = 98.429, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 43893 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 10,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 171, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43894 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 32, `stat_value2` = 14,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 220, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43896 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 12,
    `stat_value3` = 7, `stat_value4` = 62, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 30.112,
    `dmg_max1` = 55.926, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 43897 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 6, `stat_value2` = 4,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 34.061,
    `dmg_max1` = 54.525, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 43898 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 17,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 113.753,
    `dmg_max1` = 159.367, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 43899 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 4,
    `stat_value3` = 4, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 39.746,
    `dmg_max1` = 74.121, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 43900 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 5,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43903 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 74, `stat_value1` = 13, `stat_value2` = 11,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 156, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43904 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 699975, `stat_value1` = 16, `stat_value2` = 17,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 204, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43905 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 18,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43906 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 74, `stat_value1` = 9, `stat_value2` = 19,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 186, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43907 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 206, `stat_value1` = 9, `stat_value2` = 11,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 171, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43908 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 10,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 154, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43909 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 699975, `stat_value1` = 6, `stat_value2` = 9,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 156, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43910 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 15,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 36.144,
    `dmg_max1` = 57.979, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 43911 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 16,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43912 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 79, `stat_value1` = 8, `stat_value2` = 3,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 150, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43913 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 206, `stat_value1` = 8, `stat_value2` = 15,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 154, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43914 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 7, `stat_value2` = 5,
    `stat_value3` = 6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 29.804,
    `dmg_max1` = 47.709, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 43915 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 5,
    `stat_value3` = 62, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 29.868,
    `dmg_max1` = 55.474, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 43916 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 10,
    `stat_value3` = 62, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 20.363,
    `dmg_max1` = 37.819, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 43917 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 74, `stat_value1` = 4, `stat_value2` = 2,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 49.182,
    `dmg_max1` = 91.807, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 43918 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 72, `stat_value1` = 6, `stat_value2` = 11,
    `stat_value3` = 3, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 38.268,
    `dmg_max1` = 61.392, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 43919 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 74, `stat_value1` = 14, `stat_value2` = 21,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 69, `block` = 0, `dmg_min1` = 46.429,
    `dmg_max1` = 65.18, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 43920 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 16,
    `stat_value3` = 65, `stat_value4` = 18, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 45.866,
    `dmg_max1` = 73.263, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 43921 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 6,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 34.061,
    `dmg_max1` = 54.525, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 43923 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 5, `stat_value2` = 5,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43924 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 6,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43925 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 7,
    `stat_value3` = 6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43926 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 10,
    `stat_value3` = 65, `stat_value4` = 17, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 45.866,
    `dmg_max1` = 73.263, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 43927 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 4,
    `stat_value3` = 4, `stat_value4` = 4, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 49.21,
    `dmg_max1` = 91.859, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 43928 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 14,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 104.306,
    `dmg_max1` = 146.129, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 43929 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 79, `stat_value1` = 5, `stat_value2` = 8,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 254, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43930 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 79, `stat_value1` = 8, `stat_value2` = 9,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 201, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43931 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 16,
    `stat_value3` = 25, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 258, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43932 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 72, `stat_value1` = 5, `stat_value2` = 10,
    `stat_value3` = 28, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 183, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43933 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 8,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 129, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43934 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 206, `stat_value1` = 15, `stat_value2` = 8,
    `stat_value3` = 19, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 292, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43935 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 14,
    `stat_value3` = 24, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 239, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43937 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 21, `stat_value2` = 10,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43939 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 19,
    `stat_value3` = 10, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 327, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43940 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 6, `stat_value2` = 8,
    `stat_value3` = 13, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 277, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43941 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 8,
    `stat_value3` = 8, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43942 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 10,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 232, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43943 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 9,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 159, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43944 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 18, `stat_value2` = 12,
    `stat_value3` = 18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43945 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 13,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 373, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43946 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 72, `stat_value1` = 12, `stat_value2` = 10,
    `stat_value3` = 7, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43947 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 62, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 10,
    `stat_value3` = 17, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 201, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43948 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 8,
    `stat_value3` = 15, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 183, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43976 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 13,
    `stat_value3` = 21, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 292, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43977 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 14,
    `stat_value3` = 18, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 239, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43978 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 10,
    `stat_value3` = 37, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 258, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 43979 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 74, `stat_value1` = 21, `stat_value2` = 8,
    `stat_value3` = 3, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 129, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 43980 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 11,
    `stat_value3` = 14, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 183, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43981 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 61, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 10, `stat_value2` = 8,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 218, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 43982 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 44013 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 44014 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 44015 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 12,
    `stat_value3` = 13, `stat_value4` = 6, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 117, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 44016 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 2886, `stat_value1` = 8, `stat_value2` = 6,
    `stat_value3` = 13, `stat_value4` = 8, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 44017 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 10, `stat_value2` = 12,
    `stat_value3` = 14, `stat_value4` = 17, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 148, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 44018 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 16,
    `stat_value3` = 22, `stat_value4` = 19, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 212, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44019 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 8,
    `stat_value3` = 13, `stat_value4` = 11, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 131, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 44020 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 7,
    `stat_value3` = 19, `stat_value4` = 11, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 187, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 44021 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 8,
    `stat_value3` = 14, `stat_value4` = 9, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 44022 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 11,
    `stat_value3` = 13, `stat_value4` = 8, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 44023 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 11,
    `stat_value3` = 11, `stat_value4` = 29, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 240, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 44024 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 12,
    `stat_value3` = 11, `stat_value4` = 11, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 131, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 44025 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 11,
    `stat_value3` = 8, `stat_value4` = 5, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 131, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 44026 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 11,
    `stat_value3` = 16, `stat_value4` = 6, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 131, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 44027 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 17,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 46.327,
    `dmg_max1` = 74.473, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 44028 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 8,
    `stat_value3` = 12, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 49.48,
    `dmg_max1` = 79.373, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 44029 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 11,
    `stat_value3` = 21, `stat_value4` = 11, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 281, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 44030 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 14,
    `stat_value3` = 22, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 356, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 44031 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 11, `stat_value2` = 8,
    `stat_value3` = 8, `stat_value4` = 13, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 1670, `block` = 48, `spellid_4` = 101648,
    `spelltrigger_4` = 1
WHERE `entry` = 44032 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 2857, `stat_value1` = 9, `stat_value2` = 6,
    `stat_value3` = 22, `stat_value4` = 6, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 44033 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 79, `stat_value1` = 6, `stat_value2` = 6,
    `stat_value3` = 15, `stat_value4` = 8, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 44034 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 72, `stat_value1` = 11, `stat_value2` = 9,
    `stat_value3` = 8, `stat_value4` = 5, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 44035 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 11,
    `stat_value3` = 7, `stat_value4` = 14, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 210, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 44036 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 16,
    `stat_value3` = 7, `stat_value4` = 11, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 181, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 44037 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 11,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 222, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 44038 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 699975, `stat_value1` = 21, `stat_value2` = 7,
    `stat_value3` = 10, `stat_value4` = 6, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 44039 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 28, `stat_value2` = 13,
    `stat_value3` = 19, `stat_value4` = 9, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 404, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44040 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 21,
    `stat_value3` = 17, `stat_value4` = 10, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 208, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 44041 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 10,
    `stat_value3` = 17, `stat_value4` = 14, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 222, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 44042 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 14,
    `stat_value3` = 8, `stat_value4` = 19, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 281, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 44043 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 32, `stat_value2` = 24,
    `stat_value3` = 16, `stat_value4` = 16, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 272, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44044 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 20,
    `stat_value3` = 20, `stat_value4` = 11, `stat_value5` = 12, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 319, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44045 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 16, `stat_value2` = 11,
    `stat_value3` = 19, `stat_value4` = 24, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 404, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44046 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 14,
    `stat_value3` = 14, `stat_value4` = 19, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 230, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44346 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 14,
    `stat_value3` = 19, `stat_value4` = 15, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 294, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44347 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 24, `stat_value2` = 21,
    `stat_value3` = 19, `stat_value4` = 7, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 345, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44348 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 26,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 436, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44349 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 19,
    `stat_value3` = 19, `stat_value4` = 14, `stat_value5` = 10, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 390, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44354 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 14,
    `stat_value3` = 20, `stat_value4` = 15, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 262, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44355 AND `ItemLevel` = 167;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 33, `stat_value2` = 21,
    `stat_value3` = 11, `stat_value4` = 20, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 335, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44356 AND `ItemLevel` = 167;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 27, `stat_value2` = 12,
    `stat_value3` = 20, `stat_value4` = 13, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 497, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44357 AND `ItemLevel` = 167;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 12,
    `stat_value3` = 14, `stat_value4` = 10, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 197, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 44378 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 28, `stat_value2` = 8,
    `stat_value3` = 21, `stat_value4` = 8, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 251, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 44379 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 12,
    `stat_value3` = 14, `stat_value4` = 10, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 294, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 44380 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 17, `stat_value2` = 9,
    `stat_value3` = 14, `stat_value4` = 12, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 374, `block` = 0, `spellid_4` = 101625,
    `spelltrigger_4` = 1
WHERE `entry` = 44381 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 23, `stat_value2` = 14,
    `stat_value3` = 15, `stat_value4` = 19, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 269, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44382 AND `ItemLevel` = 183;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 21, `stat_value2` = 30,
    `stat_value3` = 16, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 511, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44383 AND `ItemLevel` = 183;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 23, `stat_value2` = 14,
    `stat_value3` = 19, `stat_value4` = 15, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 401, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44384 AND `ItemLevel` = 183;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 23, `stat_value2` = 14,
    `stat_value3` = 15, `stat_value4` = 19, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 344, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44385 AND `ItemLevel` = 183;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 11,
    `stat_value3` = 5, `stat_value4` = 7, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 44386 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 13, `stat_value2` = 8,
    `stat_value3` = 11, `stat_value4` = 6, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 44387 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 6,
    `stat_value3` = 13, `stat_value4` = 11, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 44388 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 9,
    `stat_value3` = 6, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 73.756,
    `dmg_max1` = 137.728, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 44393 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 4,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 79.378,
    `dmg_max1` = 147.637, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 44394 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 6, `stat_value2` = 4,
    `stat_value3` = 9, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 79.378,
    `dmg_max1` = 147.637, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101645, `spelltrigger_4` = 1
WHERE `entry` = 44395 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 44579 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 38, `stat_value2` = 16,
    `stat_value3` = 19, `stat_value4` = 14, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 294, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44583 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 15,
    `stat_value3` = 13, `stat_value4` = 28, `stat_value5` = 11, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 345, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44590 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 19, `stat_value2` = 15,
    `stat_value3` = 13, `stat_value4` = 28, `stat_value5` = 11, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 345, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44591 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 24, `stat_value2` = 21,
    `stat_value3` = 19, `stat_value4` = 7, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 345, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44592 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 14,
    `stat_value3` = 14, `stat_value4` = 19, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 230, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44593 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 38, `stat_value2` = 16,
    `stat_value3` = 19, `stat_value4` = 14, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 294, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44594 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 22, `stat_value2` = 14,
    `stat_value3` = 19, `stat_value4` = 15, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 294, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44595 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 15, `stat_value2` = 26,
    `stat_value3` = 11, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 436, `block` = 0, `spellid_4` = 101638,
    `spelltrigger_4` = 1
WHERE `entry` = 44596 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 20, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 44597 AND `ItemLevel` = 146;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 6,
    `stat_value3` = 5, `stat_value4` = 8, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 49.485,
    `dmg_max1` = 79.38, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 44734 AND `ItemLevel` = 175;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 6,
    `stat_value3` = 4, `stat_value4` = 8, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 80.508,
    `dmg_max1` = 128.879, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 44735 AND `ItemLevel` = 175;

UPDATE `item_template` SET
    `ItemLevel` = 64, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 6,
    `stat_value3` = 8, `stat_value4` = 5, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 52.639,
    `dmg_max1` = 84.267, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 44736 AND `ItemLevel` = 175;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 12, `stat_value2` = 4,
    `stat_value3` = 7, `stat_value4` = 6, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 46.388,
    `dmg_max1` = 74.412, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 44745 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 9, `stat_value2` = 8,
    `stat_value3` = 6, `stat_value4` = 8, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 52.253,
    `dmg_max1` = 83.647, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 44746 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 8, `stat_value2` = 4,
    `stat_value3` = 11, `stat_value4` = 4, `stat_value5` = 85, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 32.897,
    `dmg_max1` = 61.099, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101648, `spelltrigger_4` = 1
WHERE `entry` = 44747 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 63, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 14, `stat_value2` = 21,
    `stat_value3` = 16, `stat_value4` = 16, `stat_value5` = 87, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 0, `block` = 0, `dmg_min1` = 63.276,
    `dmg_max1` = 100.858, `dmg_min2` = 0.0, `dmg_max2` = 0.0, `spellid_4` = 101696, `spelltrigger_4` = 1
WHERE `entry` = 44748 AND `ItemLevel` = 174;

UPDATE `item_template` SET
    `ItemLevel` = 60, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 53097 AND `ItemLevel` = 80;

UPDATE `item_template` SET
    `ItemLevel` = 60, `RequiredLevel` = 60, `socketBonus` = 0, `stat_value1` = 0, `stat_value2` = 0,
    `stat_value3` = 0, `stat_value4` = 0, `stat_value5` = 0, `stat_value6` = 0, `stat_value7` = 0,
    `stat_value8` = 0, `stat_value9` = 0, `stat_value10` = 0, `holy_res` = 0, `fire_res` = 0, `nature_res` = 0,
    `frost_res` = 0, `shadow_res` = 0, `arcane_res` = 0, `armor` = 94, `block` = 0, `spellid_4` = 101620,
    `spelltrigger_4` = 1
WHERE `entry` = 54617 AND `ItemLevel` = 80;
