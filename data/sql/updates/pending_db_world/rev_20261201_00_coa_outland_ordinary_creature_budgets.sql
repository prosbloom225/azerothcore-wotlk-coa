-- Extend the existing level-60 outdoor baseline to omitted ordinary combatants.
-- Preserve existing budgets when a zone and entry already have one.
INSERT INTO `coa_zone_creature_budget`
    (`zone_id`, `entry`, `level`, `health`, `melee_multiplier`, `spell_multiplier`, `comment`)
VALUES
(3519, 18468, 60, 97090, 1, 1, 'Teromoth'),
(3519, 18469, 60, 97090, 1, 1, 'Royal Teromoth'),
(3519, 21804, 60, 43690, 1, 1, 'Skettis Kaliri'),
(3519, 22105, 60, 97090, 1, 1, 'Decrepit Clefthoof'),
(3518, 17128, 60, 97090, 1, 1, 'Windroc'),
(3518, 17130, 60, 97090, 1, 1, 'Talbuk Stag'),
(3518, 17131, 60, 97090, 1, 1, 'Talbuk Thorngrazer'),
(3518, 18205, 60, 97090, 1, 1, 'Clefthoof'),
(3518, 18334, 60, 116510, 1, 1, 'Wild Elekk'),
(3518, 18964, 60, 63120, 1, 1, 'Injured Talbuk'),
(3518, 23026, 60, 97090, 1, 1, 'Twilight Serpent'),
(3522, 20713, 60, 38840, 1, 1, 'Fey Drake'),
(3522, 20747, 60, 131070, 1, 1, 'Silkwing Larva'),
(3522, 20748, 60, 97090, 1, 1, 'Thunderlord Dire Wolf'),
(3522, 21004, 60, 121360, 1, 1, 'Lesser Nether Drake'),
(3522, 21040, 60, 38840, 1, 1, 'Outraged Raven''s Wood Sapling'),
(3522, 21042, 60, 97090, 1, 1, 'Dire Raven'),
(3522, 21380, 60, 106800, 1, 1, 'Greater Crust Burster'),
(3522, 21381, 60, 97090, 1, 1, 'Young Crust Burster'),
(3522, 22181, 60, 85460, 1, 1, 'Aether Ray'),
(3523, 18877, 60, 121360, 1, 1, 'Nether Drake'),
(3523, 20332, 60, 97090, 1, 1, 'Nether Dragon'),
(3523, 20340, 60, 97090, 1, 1, 'Fleshfiend'),
(3523, 20495, 60, 97090, 1, 1, 'Skeletal Stallion'),
(3523, 20501, 60, 97090, 1, 1, 'Seeping Sludge'),
(3523, 20610, 60, 97090, 1, 1, 'Talbuk Doe'),
(3523, 20611, 60, 97090, 1, 1, 'Shimmerwing Moth'),
(3523, 20774, 60, 97090, 1, 1, 'Farahlon Lasher'),
(3523, 20778, 60, 97090, 1, 1, 'Void Waste'),
(3520, 22265, 60, 97090, 1, 1, 'Shadowwing Owl'),
(3520, 23285, 60, 97090, 1, 1, 'Nethermine Burster'),
(3520, 23286, 60, 72830, 1, 1, 'Black Blood of Draenor'),
(4080, 24972, 60, 320460, 1, 1, 'Erratic Sentry')
ON DUPLICATE KEY UPDATE `entry` = `coa_zone_creature_budget`.`entry`;
