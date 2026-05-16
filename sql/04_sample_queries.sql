USE jc2504_fortnite;

-- Assignment 5, query 1:
-- Top 10 weapons ordered by eliminations, with a minimum sample size 2.
SELECT
  season_name,
  playlist_name,
  weapon_name,
  variant_name,
  rarity,
  total_eliminations,
  headshot_eliminations,
  headshot_rate,
  average_distance_m,
  unique_eliminators,
  matches_seen
FROM v_weapon_effectiveness
WHERE total_eliminations >= 2
ORDER BY total_eliminations DESC, headshot_rate DESC, weapon_name
LIMIT 10;

-- Assignment 5, query 2:
-- Top 10 high headshot rate weapons, with a minimum sample size 2.
SELECT
  season_name,
  playlist_name,
  weapon_name,
  variant_name,
  rarity,
  total_eliminations,
  headshot_eliminations,
  headshot_rate,
  average_distance_m,
  unique_eliminators,
  matches_seen
FROM v_weapon_effectiveness
WHERE total_eliminations >= 2
ORDER BY headshot_rate DESC, total_eliminations DESC, weapon_name
LIMIT 10;

-- Assignment 6, query 1:
-- Find one player's top 5 rivals by encounter count, with names.
SET @target_player_id := 1;

SELECT
  season_name,
  CASE
    WHEN player_low_id = @target_player_id THEN player_high_id
    ELSE player_low_id
  END AS rival_player_id,
  CASE
    WHEN player_low_id = @target_player_id THEN player_high_name
    ELSE player_low_name
  END AS rival_name,
  CASE
    WHEN player_low_id = @target_player_id THEN low_eliminated_high_count
    ELSE high_eliminated_low_count
  END AS target_eliminated_rival_count,
  CASE
    WHEN player_low_id = @target_player_id THEN high_eliminated_low_count
    ELSE low_eliminated_high_count
  END AS rival_eliminated_target_count,
  total_encounters,
  latest_match_id,
  latest_event_time_seconds
FROM v_player_rivalries
WHERE @target_player_id IN (player_low_id, player_high_id)
ORDER BY total_encounters DESC, rival_name
LIMIT 5;

-- Assignment 6, query 2:
-- Find the most even rivalries, with a minimum sample size 2.
SELECT
  season_name,
  player_low_name,
  player_high_name,
  low_eliminated_high_count,
  high_eliminated_low_count,
  total_encounters,
  balance_gap,
  latest_match_id,
  latest_event_time_seconds
FROM v_player_rivalries
WHERE total_encounters >= 2
ORDER BY balance_gap ASC, total_encounters DESC, player_low_name, player_high_name
LIMIT 10;

-- Assignment 7, query 1:
-- Top outfits by win rate, with a minimum sample size 2.
SELECT
  season_name,
  playlist_name,
  outfit_name,
  variant_name,
  rarity,
  appearances,
  unique_players,
  wins,
  win_rate,
  average_placement,
  average_eliminations,
  average_damage_dealt
FROM v_outfit_match_results
WHERE appearances >= 2
ORDER BY win_rate DESC, appearances DESC, average_placement ASC, outfit_name
LIMIT 10;

-- Assignment 7, query 2:
-- The brief repeats the rivalry query from Assignment 6. For the outfit view,
-- this query finds outfits whose win rate is closest to 50/50, with sample size > 2.
SELECT
  season_name,
  outfit_name,
  variant_name,
  rarity,
  GROUP_CONCAT(DISTINCT playlist_name ORDER BY playlist_name SEPARATOR ', ') AS playlists_seen,
  SUM(appearances) AS appearances,
  SUM(wins) AS wins,
  ROUND(SUM(wins) / SUM(appearances), 4) AS win_rate,
  ABS(ROUND(SUM(wins) / SUM(appearances), 4) - 0.5000) AS distance_from_even_rate,
  ROUND(SUM(average_placement * appearances) / SUM(appearances), 2) AS average_placement,
  ROUND(SUM(average_eliminations * appearances) / SUM(appearances), 2) AS average_eliminations
FROM v_outfit_match_results
GROUP BY
  season_id,
  season_name,
  outfit_variant_id,
  outfit_name,
  variant_name,
  rarity
HAVING SUM(appearances) > 2
ORDER BY distance_from_even_rate ASC, appearances DESC, outfit_name
LIMIT 10;
