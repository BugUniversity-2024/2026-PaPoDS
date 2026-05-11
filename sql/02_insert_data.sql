USE jc2504_fortnite;

INSERT INTO seasons
  (season_id, chapter_no, season_no, season_name, start_date, end_date, map_version)
VALUES
  (1, 5, 4, 'Chapter 5 Season 4: Absolute Doom', '2024-08-16', '2024-11-02', 'C5S4-Island-v31'),
  (2, 6, 1, 'Chapter 6 Season 1: Hunters', '2024-12-01', '2025-02-21', 'C6S1-Island-v33');

INSERT INTO playlists
  (playlist_id, playlist_name, mode_name, team_size, build_enabled, ranked_enabled, max_players)
VALUES
  (1, 'Solo Zero Build Ranked', 'Solo', 1, FALSE, TRUE, 100),
  (2, 'Duos Build Unranked', 'Duo', 2, TRUE, FALSE, 100),
  (3, 'Squads Zero Build Ranked', 'Squad', 4, FALSE, TRUE, 100);

INSERT INTO players
  (player_id, display_name, region, account_level, platform, created_at)
VALUES
  (1, 'NovaFox', 'EU', 128, 'PC', '2022-03-18'),
  (2, 'RiftQueen', 'NA-East', 141, 'PlayStation', '2021-11-05'),
  (3, 'StormByte', 'Asia', 117, 'PC', '2023-01-24'),
  (4, 'LootLlama', 'EU', 96, 'Xbox', '2023-04-09'),
  (5, 'ZeroAce', 'NA-West', 152, 'PC', '2020-09-13'),
  (6, 'BuildBoss', 'EU', 134, 'PC', '2021-07-21'),
  (7, 'SkyDrift', 'OCE', 105, 'Switch', '2023-06-30'),
  (8, 'PixelPunk', 'Asia', 88, 'Mobile', '2024-02-12');

INSERT INTO matches
  (match_id, season_id, playlist_id, started_at, ended_at, duration_seconds, player_count,
   storm_circle_count, total_eliminations, winning_team_id)
VALUES
  (1001, 1, 1, '2024-09-03 18:00:00', '2024-09-03 18:21:00', 1260, 8, 8, 7, NULL),
  (1002, 1, 2, '2024-09-10 19:10:00', '2024-09-10 19:31:00', 1260, 8, 7, 6, NULL),
  (1003, 1, 3, '2024-10-01 20:00:00', '2024-10-01 20:18:00', 1080, 8, 6, 4, NULL),
  (1004, 2, 1, '2024-12-09 18:30:00', '2024-12-09 18:53:00', 1380, 8, 9, 7, NULL),
  (1005, 2, 2, '2025-01-08 19:20:00', '2025-01-08 19:41:00', 1260, 8, 7, 6, NULL),
  (1006, 2, 3, '2025-01-28 20:15:00', '2025-01-28 20:34:00', 1140, 8, 6, 4, NULL);

INSERT INTO teams
  (team_id, match_id, team_number, party_name, team_placement, team_eliminations,
   team_revives, team_reboots, team_materials_used)
VALUES
  (101, 1001, 1, 'Nova Solo', 1, 3, 0, 0, 0),
  (102, 1001, 2, 'Storm Solo', 2, 2, 0, 0, 0),
  (103, 1001, 3, 'Sky Solo', 3, 1, 0, 0, 0),
  (104, 1001, 4, 'Build Solo', 4, 1, 0, 0, 0),
  (105, 1001, 5, 'Pixel Solo', 5, 0, 0, 0, 0),
  (106, 1001, 6, 'Loot Solo', 6, 0, 0, 0, 0),
  (107, 1001, 7, 'Zero Solo', 7, 0, 0, 0, 0),
  (108, 1001, 8, 'Rift Solo', 8, 0, 0, 0, 0),

  (201, 1002, 1, 'Supply Pair', 3, 1, 1, 0, 820),
  (202, 1002, 2, 'Rift Riders', 1, 4, 2, 1, 1450),
  (203, 1002, 3, 'Storm Zero', 2, 1, 1, 0, 980),
  (204, 1002, 4, 'Builder Pixels', 4, 0, 0, 0, 430),

  (301, 1003, 1, 'Old Island', 2, 0, 0, 0, 0),
  (302, 1003, 2, 'New Circle', 1, 4, 2, 1, 0),

  (401, 1004, 1, 'Nova Solo II', 8, 0, 0, 0, 0),
  (402, 1004, 2, 'Rift Solo II', 2, 1, 0, 0, 0),
  (403, 1004, 3, 'Storm Solo II', 1, 4, 0, 0, 0),
  (404, 1004, 4, 'Loot Solo II', 6, 0, 0, 0, 0),
  (405, 1004, 5, 'Zero Solo II', 7, 0, 0, 0, 0),
  (406, 1004, 6, 'Build Solo II', 3, 1, 0, 0, 0),
  (407, 1004, 7, 'Sky Solo II', 5, 0, 0, 0, 0),
  (408, 1004, 8, 'Pixel Solo II', 4, 1, 0, 0, 0),

  (501, 1005, 1, 'Nova Zero', 2, 2, 1, 0, 1260),
  (502, 1005, 2, 'Rift Sky', 3, 0, 0, 0, 670),
  (503, 1005, 3, 'Storm Pixels', 4, 0, 0, 0, 590),
  (504, 1005, 4, 'Loot Builders', 1, 4, 2, 1, 1840),

  (601, 1006, 1, 'First Drop', 1, 4, 1, 0, 0),
  (602, 1006, 2, 'Final Storm', 2, 0, 0, 0, 0);

UPDATE matches SET winning_team_id = 101 WHERE match_id = 1001;
UPDATE matches SET winning_team_id = 202 WHERE match_id = 1002;
UPDATE matches SET winning_team_id = 302 WHERE match_id = 1003;
UPDATE matches SET winning_team_id = 403 WHERE match_id = 1004;
UPDATE matches SET winning_team_id = 504 WHERE match_id = 1005;
UPDATE matches SET winning_team_id = 601 WHERE match_id = 1006;

INSERT INTO match_participants
  (match_participant_id, match_id, player_id, team_id, placement, is_winner, eliminations,
   assists, deaths, damage_dealt, damage_taken, accuracy_percent, headshots, revives,
   distance_travelled_m, materials_harvested, materials_used, survival_seconds)
VALUES
  (1, 1001, 1, 101, 1, TRUE, 3, 0, 0, 812, 164, 39.50, 2, 0, 4530, 0, 0, 1260),
  (2, 1001, 2, 108, 8, FALSE, 0, 0, 1, 145, 236, 21.00, 0, 0, 1810, 0, 0, 300),
  (3, 1001, 3, 102, 2, FALSE, 2, 1, 1, 604, 441, 32.40, 1, 0, 4012, 0, 0, 1150),
  (4, 1001, 4, 106, 6, FALSE, 0, 1, 1, 228, 331, 24.70, 0, 0, 2380, 0, 0, 530),
  (5, 1001, 5, 107, 7, FALSE, 0, 0, 1, 173, 290, 19.20, 0, 0, 2140, 0, 0, 410),
  (6, 1001, 6, 104, 4, FALSE, 1, 0, 1, 356, 409, 27.60, 0, 0, 3210, 0, 0, 800),
  (7, 1001, 7, 103, 3, FALSE, 1, 0, 1, 482, 377, 30.10, 1, 0, 3670, 0, 0, 950),
  (8, 1001, 8, 105, 5, FALSE, 0, 0, 1, 201, 355, 22.90, 0, 0, 2605, 0, 0, 650),

  (9, 1002, 1, 201, 3, FALSE, 0, 1, 1, 184, 322, 23.50, 0, 0, 2190, 620, 410, 250),
  (10, 1002, 2, 202, 1, TRUE, 2, 1, 0, 694, 244, 36.20, 1, 1, 4210, 790, 610, 1260),
  (11, 1002, 3, 203, 2, FALSE, 0, 1, 1, 265, 506, 25.30, 0, 1, 3450, 540, 390, 510),
  (12, 1002, 4, 201, 3, FALSE, 1, 0, 1, 376, 391, 29.80, 0, 1, 2804, 700, 410, 900),
  (13, 1002, 5, 203, 2, FALSE, 1, 0, 1, 432, 470, 31.10, 0, 0, 3830, 610, 590, 1180),
  (14, 1002, 6, 204, 4, FALSE, 0, 0, 1, 152, 284, 18.40, 0, 0, 1745, 350, 220, 620),
  (15, 1002, 7, 202, 1, TRUE, 2, 2, 0, 716, 263, 34.90, 2, 1, 4375, 980, 840, 1260),
  (16, 1002, 8, 204, 4, FALSE, 0, 0, 1, 118, 221, 17.90, 0, 0, 1620, 280, 210, 380),

  (17, 1003, 1, 301, 2, FALSE, 0, 0, 1, 210, 371, 20.40, 0, 0, 3010, 0, 0, 520),
  (18, 1003, 2, 302, 1, TRUE, 1, 1, 0, 421, 218, 33.10, 0, 1, 4080, 0, 0, 1080),
  (19, 1003, 3, 301, 2, FALSE, 0, 0, 1, 173, 332, 19.60, 0, 0, 2560, 0, 0, 220),
  (20, 1003, 4, 302, 1, TRUE, 1, 1, 0, 392, 261, 28.20, 0, 1, 3995, 0, 0, 1080),
  (21, 1003, 5, 302, 1, TRUE, 1, 0, 0, 510, 197, 35.50, 0, 0, 4210, 0, 0, 1080),
  (22, 1003, 6, 301, 2, FALSE, 0, 0, 1, 122, 284, 18.70, 0, 0, 2380, 0, 0, 690),
  (23, 1003, 7, 302, 1, TRUE, 1, 0, 0, 455, 205, 34.20, 1, 0, 4150, 0, 0, 1080),
  (24, 1003, 8, 301, 2, FALSE, 0, 1, 1, 241, 347, 24.90, 0, 0, 2860, 0, 0, 340),

  (25, 1004, 1, 401, 8, FALSE, 0, 0, 1, 160, 312, 18.80, 0, 0, 1950, 0, 0, 260),
  (26, 1004, 2, 402, 2, FALSE, 1, 1, 1, 484, 455, 31.70, 1, 0, 4300, 0, 0, 1150),
  (27, 1004, 3, 403, 1, TRUE, 4, 0, 0, 940, 201, 42.60, 3, 0, 4820, 0, 0, 1380),
  (28, 1004, 4, 404, 6, FALSE, 0, 0, 1, 208, 317, 22.10, 0, 0, 2260, 0, 0, 420),
  (29, 1004, 5, 405, 7, FALSE, 0, 0, 1, 195, 344, 20.60, 0, 0, 2055, 0, 0, 340),
  (30, 1004, 6, 406, 3, FALSE, 1, 1, 1, 438, 492, 29.20, 0, 0, 3710, 0, 0, 910),
  (31, 1004, 7, 407, 5, FALSE, 0, 0, 1, 155, 298, 18.90, 0, 0, 2510, 0, 0, 540),
  (32, 1004, 8, 408, 4, FALSE, 1, 0, 1, 342, 416, 27.80, 1, 0, 3050, 0, 0, 750),

  (33, 1005, 1, 501, 2, FALSE, 1, 0, 1, 402, 461, 29.70, 0, 1, 3920, 820, 710, 1070),
  (34, 1005, 2, 502, 3, FALSE, 0, 0, 1, 144, 283, 20.30, 0, 0, 1880, 390, 270, 200),
  (35, 1005, 3, 503, 4, FALSE, 0, 1, 1, 203, 338, 22.40, 0, 0, 2290, 430, 290, 620),
  (36, 1005, 4, 504, 1, TRUE, 2, 2, 0, 671, 230, 35.80, 1, 2, 4380, 1010, 910, 1260),
  (37, 1005, 5, 501, 2, FALSE, 1, 1, 1, 426, 477, 30.50, 0, 0, 4110, 760, 680, 860),
  (38, 1005, 6, 504, 1, TRUE, 2, 1, 0, 705, 256, 37.20, 0, 1, 4485, 1180, 930, 1260),
  (39, 1005, 7, 502, 3, FALSE, 0, 0, 1, 167, 292, 19.50, 0, 0, 2025, 480, 310, 450),
  (40, 1005, 8, 503, 4, FALSE, 0, 0, 1, 132, 249, 17.60, 0, 0, 1715, 360, 250, 320),

  (41, 1006, 1, 601, 1, TRUE, 1, 0, 0, 385, 174, 32.20, 1, 0, 3600, 0, 0, 1140),
  (42, 1006, 2, 601, 1, TRUE, 1, 1, 0, 402, 193, 33.70, 0, 1, 3710, 0, 0, 1140),
  (43, 1006, 3, 601, 1, TRUE, 1, 1, 0, 455, 168, 36.90, 1, 0, 3880, 0, 0, 1140),
  (44, 1006, 4, 601, 1, TRUE, 1, 0, 0, 366, 204, 29.10, 0, 0, 3520, 0, 0, 1140),
  (45, 1006, 5, 602, 2, FALSE, 0, 0, 1, 190, 286, 21.80, 0, 0, 2440, 0, 0, 360),
  (46, 1006, 6, 602, 2, FALSE, 0, 0, 1, 184, 301, 20.40, 0, 0, 2370, 0, 0, 480),
  (47, 1006, 7, 602, 2, FALSE, 0, 0, 1, 171, 276, 19.90, 0, 0, 2265, 0, 0, 610),
  (48, 1006, 8, 602, 2, FALSE, 0, 0, 1, 158, 263, 18.70, 0, 0, 2180, 0, 0, 740);

INSERT INTO cosmetics
  (cosmetic_id, cosmetic_name, cosmetic_type, rarity, series_name, release_date)
VALUES
  (1, 'Renegade Raider', 'Outfit', 'Rare', NULL, '2017-10-26'),
  (2, 'Peely', 'Outfit', 'Epic', NULL, '2019-02-28'),
  (3, 'Drift', 'Outfit', 'Legendary', NULL, '2018-07-12'),
  (4, 'Lynx', 'Outfit', 'Legendary', NULL, '2018-12-06'),
  (5, 'Midas', 'Outfit', 'Legendary', NULL, '2020-02-20'),
  (6, 'Backup Plan', 'Back Bling', 'Legendary', NULL, '2018-05-01'),
  (7, 'Rift Edge', 'Pickaxe', 'Epic', NULL, '2018-07-12'),
  (8, 'Downshift', 'Glider', 'Rare', NULL, '2018-01-14'),
  (9, 'Lightning', 'Contrail', 'Rare', NULL, '2018-05-01'),
  (10, 'Gold Touch', 'Wrap', 'Epic', NULL, '2020-02-20'),
  (11, 'Victory Flip', 'Emote', 'Rare', NULL, '2021-06-08');

INSERT INTO cosmetic_variants
  (cosmetic_variant_id, cosmetic_id, variant_name, style_name, primary_color, secondary_color, is_default)
VALUES
  (100, 1, 'Default', 'Classic Raider', 'Brown', 'Orange', TRUE),
  (101, 2, 'Default', 'Classic Peely', 'Yellow', 'Brown', TRUE),
  (102, 3, 'Stage 5', 'Full Drift', 'Pink', 'Gold', FALSE),
  (103, 4, 'Black', 'Black Lynx', 'Black', 'Blue', FALSE),
  (104, 5, 'Gold', 'Golden King', 'Gold', 'Black', FALSE),
  (200, 6, 'Default', 'Standard Pack', 'Black', 'Red', TRUE),
  (300, 7, 'Default', 'Neon Edge', 'Pink', 'Blue', TRUE),
  (400, 8, 'Default', 'Blue Canopy', 'Blue', 'White', TRUE),
  (500, 9, 'Default', 'Storm Trail', 'Blue', 'Purple', TRUE),
  (600, 10, 'Default', 'Gold Weapon Wrap', 'Gold', 'Black', TRUE),
  (700, 11, 'Default', 'Victory Flip', 'White', 'Blue', TRUE);

INSERT INTO player_cosmetic_ownership
  (ownership_id, player_id, cosmetic_id, unlock_source, unlock_date, purchase_price_vbucks, battle_pass_level)
VALUES
  (1, 1, 1, 'Shop', '2022-04-10', 1200, NULL),
  (2, 1, 6, 'Battle Pass', '2022-04-10', NULL, 55),
  (3, 1, 7, 'Battle Pass', '2022-04-10', NULL, 72),
  (4, 2, 3, 'Battle Pass', '2021-12-01', NULL, 1),
  (5, 2, 8, 'Shop', '2022-01-05', 800, NULL),
  (6, 3, 4, 'Battle Pass', '2023-01-24', NULL, 1),
  (7, 3, 9, 'Event', '2023-02-10', NULL, NULL),
  (8, 4, 2, 'Battle Pass', '2023-04-09', NULL, 47),
  (9, 4, 11, 'Quest', '2023-04-22', NULL, NULL),
  (10, 5, 5, 'Battle Pass', '2020-03-01', NULL, 100),
  (11, 5, 10, 'Battle Pass', '2020-03-01', NULL, 85),
  (12, 6, 4, 'Gift', '2022-09-12', NULL, NULL),
  (13, 7, 3, 'Battle Pass', '2023-07-03', NULL, 1),
  (14, 8, 1, 'Shop', '2024-02-20', 1200, NULL);

INSERT INTO player_loadout_snapshots
  (loadout_snapshot_id, match_id, player_id, outfit_variant_id, back_bling_variant_id,
   pickaxe_variant_id, glider_variant_id, contrail_variant_id, wrap_variant_id,
   emote_variant_id, snapshot_time)
VALUES
  (1, 1001, 1, 100, 200, 300, 400, 500, 600, 700, '2024-09-03 17:59:30'),
  (2, 1001, 2, 102, 200, 300, 400, 500, 600, 700, '2024-09-03 17:59:30'),
  (3, 1001, 3, 103, 200, 300, 400, 500, 600, 700, '2024-09-03 17:59:30'),
  (4, 1001, 4, 101, 200, 300, 400, 500, 600, 700, '2024-09-03 17:59:30'),
  (5, 1001, 5, 104, 200, 300, 400, 500, 600, 700, '2024-09-03 17:59:30'),
  (6, 1001, 6, 103, 200, 300, 400, 500, 600, 700, '2024-09-03 17:59:30'),
  (7, 1001, 7, 102, 200, 300, 400, 500, 600, 700, '2024-09-03 17:59:30'),
  (8, 1001, 8, 100, 200, 300, 400, 500, 600, 700, '2024-09-03 17:59:30'),

  (9, 1002, 1, 100, 200, 300, 400, 500, 600, 700, '2024-09-10 19:09:30'),
  (10, 1002, 2, 102, 200, 300, 400, 500, 600, 700, '2024-09-10 19:09:30'),
  (11, 1002, 3, 103, 200, 300, 400, 500, 600, 700, '2024-09-10 19:09:30'),
  (12, 1002, 4, 101, 200, 300, 400, 500, 600, 700, '2024-09-10 19:09:30'),
  (13, 1002, 5, 104, 200, 300, 400, 500, 600, 700, '2024-09-10 19:09:30'),
  (14, 1002, 6, 103, 200, 300, 400, 500, 600, 700, '2024-09-10 19:09:30'),
  (15, 1002, 7, 102, 200, 300, 400, 500, 600, 700, '2024-09-10 19:09:30'),
  (16, 1002, 8, 100, 200, 300, 400, 500, 600, 700, '2024-09-10 19:09:30'),

  (17, 1003, 1, 100, 200, 300, 400, 500, 600, 700, '2024-10-01 19:59:30'),
  (18, 1003, 2, 102, 200, 300, 400, 500, 600, 700, '2024-10-01 19:59:30'),
  (19, 1003, 3, 103, 200, 300, 400, 500, 600, 700, '2024-10-01 19:59:30'),
  (20, 1003, 4, 101, 200, 300, 400, 500, 600, 700, '2024-10-01 19:59:30'),
  (21, 1003, 5, 104, 200, 300, 400, 500, 600, 700, '2024-10-01 19:59:30'),
  (22, 1003, 6, 103, 200, 300, 400, 500, 600, 700, '2024-10-01 19:59:30'),
  (23, 1003, 7, 102, 200, 300, 400, 500, 600, 700, '2024-10-01 19:59:30'),
  (24, 1003, 8, 100, 200, 300, 400, 500, 600, 700, '2024-10-01 19:59:30'),

  (25, 1004, 1, 100, 200, 300, 400, 500, 600, 700, '2024-12-09 18:29:30'),
  (26, 1004, 2, 102, 200, 300, 400, 500, 600, 700, '2024-12-09 18:29:30'),
  (27, 1004, 3, 103, 200, 300, 400, 500, 600, 700, '2024-12-09 18:29:30'),
  (28, 1004, 4, 101, 200, 300, 400, 500, 600, 700, '2024-12-09 18:29:30'),
  (29, 1004, 5, 104, 200, 300, 400, 500, 600, 700, '2024-12-09 18:29:30'),
  (30, 1004, 6, 103, 200, 300, 400, 500, 600, 700, '2024-12-09 18:29:30'),
  (31, 1004, 7, 102, 200, 300, 400, 500, 600, 700, '2024-12-09 18:29:30'),
  (32, 1004, 8, 100, 200, 300, 400, 500, 600, 700, '2024-12-09 18:29:30'),

  (33, 1005, 1, 100, 200, 300, 400, 500, 600, 700, '2025-01-08 19:19:30'),
  (34, 1005, 2, 102, 200, 300, 400, 500, 600, 700, '2025-01-08 19:19:30'),
  (35, 1005, 3, 103, 200, 300, 400, 500, 600, 700, '2025-01-08 19:19:30'),
  (36, 1005, 4, 101, 200, 300, 400, 500, 600, 700, '2025-01-08 19:19:30'),
  (37, 1005, 5, 104, 200, 300, 400, 500, 600, 700, '2025-01-08 19:19:30'),
  (38, 1005, 6, 103, 200, 300, 400, 500, 600, 700, '2025-01-08 19:19:30'),
  (39, 1005, 7, 102, 200, 300, 400, 500, 600, 700, '2025-01-08 19:19:30'),
  (40, 1005, 8, 100, 200, 300, 400, 500, 600, 700, '2025-01-08 19:19:30'),

  (41, 1006, 1, 100, 200, 300, 400, 500, 600, 700, '2025-01-28 20:14:30'),
  (42, 1006, 2, 102, 200, 300, 400, 500, 600, 700, '2025-01-28 20:14:30'),
  (43, 1006, 3, 103, 200, 300, 400, 500, 600, 700, '2025-01-28 20:14:30'),
  (44, 1006, 4, 101, 200, 300, 400, 500, 600, 700, '2025-01-28 20:14:30'),
  (45, 1006, 5, 104, 200, 300, 400, 500, 600, 700, '2025-01-28 20:14:30'),
  (46, 1006, 6, 103, 200, 300, 400, 500, 600, 700, '2025-01-28 20:14:30'),
  (47, 1006, 7, 102, 200, 300, 400, 500, 600, 700, '2025-01-28 20:14:30'),
  (48, 1006, 8, 100, 200, 300, 400, 500, 600, 700, '2025-01-28 20:14:30');

INSERT INTO items
  (item_id, item_name, item_category, base_description, is_combat_item, introduced_season_id)
VALUES
  (1, 'Assault Rifle', 'Weapon', 'Versatile automatic rifle for mid-range combat.', TRUE, 1),
  (2, 'Pump Shotgun', 'Weapon', 'High burst close-range shotgun.', TRUE, 1),
  (3, 'Tactical SMG', 'Weapon', 'Fast-firing close-range submachine gun.', TRUE, 1),
  (4, 'Heavy Sniper Rifle', 'Weapon', 'Long-range rifle with high single-shot damage.', TRUE, 1),
  (5, 'Rocket Launcher', 'Weapon', 'Explosive launcher for structures and grouped enemies.', TRUE, 1),
  (6, 'Medkit', 'Healing', 'Restores health after a channel time.', FALSE, 1),
  (7, 'Shield Potion', 'Shield', 'Restores shield points.', FALSE, 1),
  (8, 'Shockwave Grenade', 'Mobility', 'Launches players without fall damage.', FALSE, 2);

INSERT INTO item_variants
  (item_variant_id, item_id, variant_name, rarity, damage, fire_rate, magazine_size,
   reload_time_seconds, effective_range_m, special_mechanic)
VALUES
  (101, 1, 'Rare Assault Rifle', 'Rare', 32.00, 5.50, 30, 2.30, 80, 'Reliable bloom recovery'),
  (102, 1, 'Epic Assault Rifle', 'Epic', 36.00, 5.50, 30, 2.10, 85, 'Improved damage and reload'),
  (201, 2, 'Rare Pump Shotgun', 'Rare', 100.00, 0.70, 5, 4.60, 18, 'High burst pellet spread'),
  (202, 2, 'Legendary Pump Shotgun', 'Legendary', 128.00, 0.70, 5, 4.20, 20, 'Very high close-range burst'),
  (301, 3, 'Rare Tactical SMG', 'Rare', 18.00, 9.00, 25, 2.20, 35, 'High fire rate'),
  (302, 3, 'Epic Tactical SMG', 'Epic', 20.00, 9.00, 25, 2.00, 38, 'Higher damage SMG'),
  (401, 4, 'Epic Heavy Sniper Rifle', 'Epic', 120.00, 0.33, 1, 4.00, 220, 'Piercing long-range shot'),
  (402, 4, 'Legendary Heavy Sniper Rifle', 'Legendary', 132.00, 0.33, 1, 3.80, 240, 'Enhanced long-range damage'),
  (501, 5, 'Epic Rocket Launcher', 'Epic', 110.00, 0.75, 1, 3.40, 120, 'Explosive splash damage'),
  (502, 5, 'Legendary Rocket Launcher', 'Legendary', 121.00, 0.75, 1, 3.10, 125, 'Higher explosive splash'),
  (601, 6, 'Standard Medkit', 'Common', NULL, NULL, NULL, NULL, NULL, 'Restores health to full'),
  (701, 7, 'Large Shield Potion', 'Rare', NULL, NULL, NULL, NULL, NULL, 'Restores 50 shield'),
  (801, 8, 'Shockwave Grenade', 'Epic', NULL, NULL, NULL, NULL, NULL, 'Impulse mobility without fall damage');

INSERT INTO item_season_availability
  (availability_id, season_id, item_variant_id, is_vaulted, available_from, available_to, loot_pool_type)
VALUES
  (1, 1, 101, FALSE, '2024-08-16', '2024-11-02', 'Core'),
  (2, 1, 102, FALSE, '2024-08-16', '2024-11-02', 'Ranked'),
  (3, 1, 201, FALSE, '2024-08-16', '2024-11-02', 'Core'),
  (4, 1, 202, FALSE, '2024-08-16', '2024-11-02', 'Core'),
  (5, 1, 301, FALSE, '2024-08-16', '2024-11-02', 'Core'),
  (6, 1, 302, FALSE, '2024-08-16', '2024-11-02', 'Ranked'),
  (7, 1, 401, FALSE, '2024-08-16', '2024-11-02', 'Core'),
  (8, 1, 501, FALSE, '2024-08-16', '2024-11-02', 'Core'),
  (9, 2, 101, FALSE, '2024-12-01', '2025-02-21', 'Core'),
  (10, 2, 102, FALSE, '2024-12-01', '2025-02-21', 'Ranked'),
  (11, 2, 201, FALSE, '2024-12-01', '2025-02-21', 'Core'),
  (12, 2, 202, FALSE, '2024-12-01', '2025-02-21', 'Core'),
  (13, 2, 301, TRUE, '2024-12-01', '2024-12-15', 'Core'),
  (14, 2, 302, FALSE, '2024-12-01', '2025-02-21', 'Ranked'),
  (15, 2, 401, FALSE, '2024-12-01', '2025-02-21', 'Core'),
  (16, 2, 501, FALSE, '2024-12-01', '2025-02-21', 'Core'),
  (17, 2, 801, FALSE, '2024-12-01', '2025-02-21', 'Core'),
  (18, 1, 502, FALSE, '2024-08-16', '2024-11-02', 'Core'),
  (19, 2, 701, FALSE, '2024-12-01', '2025-02-21', 'Core');

INSERT INTO inventory_events
  (inventory_event_id, match_id, player_id, item_variant_id, event_time_seconds,
   event_type, source_type, slot_number, ammo_count, quantity, wood_amount, stone_amount, metal_amount)
VALUES
  (1, 1001, 1, 102, 85, 'PICKUP', 'CHEST', 1, 90, 1, 0, 0, 0),
  (2, 1001, 3, 201, 102, 'PICKUP', 'FLOOR_LOOT', 1, 15, 1, 0, 0, 0),
  (3, 1002, 2, 102, 76, 'PICKUP', 'CHEST', 1, 120, 1, 150, 60, 20),
  (4, 1002, 7, 401, 132, 'PICKUP', 'SUPPLY_DROP', 2, 8, 1, 250, 120, 80),
  (5, 1002, 4, 301, 210, 'RECEIVE_FROM_ELIMINATION', 'ELIMINATED_PLAYER', 2, 70, 1, 90, 35, 10),
  (6, 1003, 5, 102, 96, 'PICKUP', 'CHEST', 1, 110, 1, 0, 0, 0),
  (7, 1003, 7, 401, 180, 'PICKUP', 'SUPPLY_DROP', 2, 6, 1, 0, 0, 0),
  (8, 1004, 3, 202, 115, 'PICKUP', 'CHEST', 1, 20, 1, 0, 0, 0),
  (9, 1004, 8, 401, 230, 'PICKUP', 'FLOOR_LOOT', 2, 5, 1, 0, 0, 0),
  (10, 1005, 6, 202, 90, 'PICKUP', 'CHEST', 1, 18, 1, 300, 150, 90),
  (11, 1005, 4, 302, 156, 'PICKUP', 'FLOOR_LOOT', 2, 90, 1, 260, 120, 60),
  (12, 1005, 1, 101, 188, 'PICKUP', 'CHEST', 1, 90, 1, 200, 80, 40),
  (13, 1006, 1, 102, 84, 'PICKUP', 'CHEST', 1, 130, 1, 0, 0, 0),
  (14, 1006, 3, 401, 120, 'PICKUP', 'SUPPLY_DROP', 2, 8, 1, 0, 0, 0),
  (15, 1006, 5, 701, 65, 'CONSUME', 'FLOOR_LOOT', NULL, 0, 1, 0, 0, 0),
  (16, 1006, 8, 801, 142, 'PICKUP', 'CHEST', 3, 0, 2, 0, 0, 0);

INSERT INTO elimination_events
  (elimination_id, match_id, eliminator_player_id, eliminated_player_id, assist_player_id,
   item_variant_id, event_time_seconds, damage_cause, distance_meters, is_headshot,
   is_knockdown, is_full_elimination)
VALUES
  (1, 1001, 1, 2, NULL, 102, 300, 'Weapon', 55.20, TRUE, FALSE, TRUE),
  (2, 1001, 3, 5, NULL, 201, 410, 'Weapon', 8.40, FALSE, FALSE, TRUE),
  (3, 1001, 6, 4, NULL, 202, 530, 'Weapon', 6.90, FALSE, FALSE, TRUE),
  (4, 1001, 7, 8, NULL, 401, 650, 'Weapon', 142.50, TRUE, FALSE, TRUE),
  (5, 1001, 1, 6, NULL, 101, 800, 'Weapon', 44.80, FALSE, FALSE, TRUE),
  (6, 1001, 3, 7, NULL, 301, 950, 'Weapon', 28.60, FALSE, FALSE, TRUE),
  (7, 1001, 1, 3, NULL, 202, 1150, 'Weapon', 9.10, TRUE, FALSE, TRUE),

  (8, 1002, 2, 1, 7, 102, 250, 'Weapon', 61.70, TRUE, FALSE, TRUE),
  (9, 1002, 7, 8, 2, 401, 380, 'Weapon', 168.20, TRUE, FALSE, TRUE),
  (10, 1002, 5, 3, NULL, 502, 510, 'Explosive', 34.90, FALSE, FALSE, TRUE),
  (11, 1002, 4, 6, NULL, 301, 620, 'Weapon', 24.40, FALSE, FALSE, TRUE),
  (12, 1002, 2, 4, 7, 201, 900, 'Weapon', 7.30, FALSE, FALSE, TRUE),
  (13, 1002, 7, 5, 2, 102, 1180, 'Weapon', 72.80, TRUE, FALSE, TRUE),
  (14, 1002, 3, 2, NULL, 201, 720, 'Weapon', 5.80, FALSE, TRUE, FALSE),

  (15, 1003, 5, 3, 2, 102, 220, 'Weapon', 48.10, FALSE, FALSE, TRUE),
  (16, 1003, 7, 8, NULL, 401, 340, 'Weapon', 151.40, TRUE, FALSE, TRUE),
  (17, 1003, 2, 1, 5, 201, 520, 'Weapon', 11.20, FALSE, FALSE, TRUE),
  (18, 1003, 4, 6, NULL, 302, 690, 'Weapon', 31.70, FALSE, FALSE, TRUE),

  (19, 1004, 2, 1, NULL, 102, 260, 'Weapon', 58.60, TRUE, FALSE, TRUE),
  (20, 1004, 3, 5, NULL, 202, 340, 'Weapon', 12.40, TRUE, FALSE, TRUE),
  (21, 1004, 6, 4, NULL, 301, 420, 'Weapon', 26.20, FALSE, FALSE, TRUE),
  (22, 1004, 8, 7, NULL, 401, 540, 'Weapon', 134.30, TRUE, FALSE, TRUE),
  (23, 1004, 3, 8, NULL, 102, 750, 'Weapon', 63.20, FALSE, FALSE, TRUE),
  (24, 1004, 3, 6, NULL, 201, 910, 'Weapon', 10.50, FALSE, FALSE, TRUE),
  (25, 1004, 3, 2, NULL, 202, 1150, 'Weapon', 8.30, TRUE, FALSE, TRUE),

  (26, 1005, 1, 2, 5, 101, 200, 'Weapon', 47.90, FALSE, FALSE, TRUE),
  (27, 1005, 6, 8, 4, 202, 320, 'Weapon', 7.80, FALSE, FALSE, TRUE),
  (28, 1005, 4, 7, 6, 302, 450, 'Weapon', 29.50, FALSE, FALSE, TRUE),
  (29, 1005, 5, 3, 1, 501, 620, 'Explosive', 42.60, FALSE, FALSE, TRUE),
  (30, 1005, 6, 5, 4, 201, 860, 'Weapon', 6.40, FALSE, FALSE, TRUE),
  (31, 1005, 4, 1, 6, 102, 1070, 'Weapon', 52.10, TRUE, FALSE, TRUE),

  (32, 1006, 1, 5, 2, 102, 360, 'Weapon', 70.40, TRUE, FALSE, TRUE),
  (33, 1006, 2, 6, 1, 202, 480, 'Weapon', 10.70, FALSE, FALSE, TRUE),
  (34, 1006, 3, 7, 4, 401, 610, 'Weapon', 172.80, TRUE, FALSE, TRUE),
  (35, 1006, 4, 8, 3, 302, 740, 'Weapon', 33.10, FALSE, FALSE, TRUE);

INSERT INTO player_rank_history
  (rank_history_id, player_id, season_id, playlist_id, match_id, rank_tier, division_no,
   rating_before, rating_after, rating_change)
VALUES
  (1, 1, 1, 1, 1001, 'Diamond', 2, 1840, 1895, 55),
  (2, 2, 1, 1, 1001, 'Platinum', 1, 1510, 1480, -30),
  (3, 2, 1, 3, 1003, 'Platinum', 2, 1580, 1625, 45),
  (4, 5, 1, 3, 1003, 'Diamond', 1, 1720, 1760, 40),
  (5, 3, 2, 1, 1004, 'Elite', 1, 2080, 2155, 75),
  (6, 1, 2, 1, 1004, 'Diamond', 3, 1905, 1870, -35),
  (7, 1, 2, 3, 1006, 'Elite', 1, 2090, 2125, 35),
  (8, 3, 2, 3, 1006, 'Elite', 2, 2180, 2215, 35);

INSERT INTO player_season_stats
  (season_stat_id, player_id, season_id, playlist_id, matches_played, wins, top10_finishes,
   total_eliminations, total_deaths, average_placement, win_rate, kd_ratio)
VALUES
  (1, 1, 1, 1, 1, 1, 1, 3, 0, 1.00, 1.0000, 3.00),
  (2, 2, 1, 1, 1, 0, 1, 0, 1, 8.00, 0.0000, 0.00),
  (3, 2, 1, 3, 1, 1, 1, 1, 0, 1.00, 1.0000, 1.00),
  (4, 5, 1, 3, 1, 1, 1, 1, 0, 1.00, 1.0000, 1.00),
  (5, 3, 2, 1, 1, 1, 1, 4, 0, 1.00, 1.0000, 4.00),
  (6, 1, 2, 1, 1, 0, 1, 0, 1, 8.00, 0.0000, 0.00),
  (7, 4, 2, 2, 1, 1, 1, 2, 0, 1.00, 1.0000, 2.00),
  (8, 6, 2, 2, 1, 1, 1, 2, 0, 1.00, 1.0000, 2.00),
  (9, 1, 2, 3, 1, 1, 1, 1, 0, 1.00, 1.0000, 1.00),
  (10, 3, 2, 3, 1, 1, 1, 1, 0, 1.00, 1.0000, 1.00);
