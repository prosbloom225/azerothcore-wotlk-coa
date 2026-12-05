-- C'Thun's body (phase two) at half its flex health on every difficulty.
UPDATE `coa_boss_flex` SET `hp_d0` = 1012840, `hp_d1` = 1350453, `hp_d2` = 2032550, `hp_d3` = 2963596,
    `comment` = 'AQ40 C\'Thun: stock 5,854,566, x6.92 at 20 players, halved for phase two'
WHERE `entry` = 15727;
