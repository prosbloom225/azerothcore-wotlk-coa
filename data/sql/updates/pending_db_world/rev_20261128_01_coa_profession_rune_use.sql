-- Profession runes are used on a target item like Bloody Jar 777999: an on-use spell that targets an item
-- (Targets 16, dummy effect) lets the client pick the item, and item_coa_profession_rune handles the use without
-- casting it. Flags 0 replaces ITEM_FLAG_HAS_LOOT (4), which made the client open the rune as an empty container.
-- The item_dbc rows give the client an icon; CoAProfessionToken streams them and the spell to the client.
DELETE FROM `spell_dbc` WHERE `ID` = 9978111;
INSERT INTO `spell_dbc` (`ID`, `Attributes`, `AttributesEx2`, `Targets`, `CastingTimeIndex`, `InterruptFlags`,
    `RangeIndex`, `EquippedItemClass`, `Effect_1`, `ImplicitTargetA_1`, `SpellVisualID_1`, `SpellIconID`,
    `Name_Lang_enUS`, `Description_Lang_enUS`, `SchoolMask`) VALUES
(9978111, 272, 8192, 16, 14, 31, 1, -1, 3, 26, 3220, 17922, 'Profession Rune',
    'Raise a profession-crafted item to this rune''s item level.', 1);

UPDATE `item_template` SET `Flags` = 0, `spellid_1` = 9978111, `spelltrigger_1` = 0, `spellcharges_1` = 0,
    `displayid` = CASE `entry` WHEN 7800165 THEN 1519 WHEN 7800168 THEN 18136 WHEN 7800172 THEN 31816
    WHEN 7800175 THEN 44334 END
WHERE `entry` IN (7800165, 7800168, 7800172, 7800175);

DELETE FROM `item_dbc` WHERE `ID` IN (7800165, 7800168, 7800172, 7800175);
INSERT INTO `item_dbc` (`ID`, `ClassID`, `SubclassID`, `Sound_Override_Subclassid`, `Material`, `DisplayInfoID`,
    `InventoryType`, `SheatheType`) VALUES
(7800165, 12, 0, -1, 7, 1519, 0, 0),
(7800168, 12, 0, -1, 7, 18136, 0, 0),
(7800172, 12, 0, -1, 7, 31816, 0, 0),
(7800175, 12, 0, -1, 7, 44334, 0, 0);
