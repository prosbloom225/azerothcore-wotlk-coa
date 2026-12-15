-- Zuramat's invisible Void Sentry casts Shadow Bolt Volley (54344, 59748).
UPDATE `coa_dungeon_rescale_budget`
SET `spell_multiplier` = CASE `difficulty`
    WHEN 0 THEN 0.16
    WHEN 1 THEN 0.24
    WHEN 2 THEN 0.32
END
WHERE `map_id` = 608 AND `entry` = 29365 AND `difficulty` IN (0, 1, 2);
