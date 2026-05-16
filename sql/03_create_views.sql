USE jc2504_fortnite;

DROP VIEW IF EXISTS v_outfit_match_results;
DROP VIEW IF EXISTS v_player_rivalries;
DROP VIEW IF EXISTS v_weapon_effectiveness;

CREATE VIEW v_weapon_effectiveness AS
SELECT
  s.season_id,
  s.season_name,
  p.playlist_id,
  p.playlist_name,
  iv.item_variant_id,
  i.item_name AS weapon_name,
  iv.variant_name,
  iv.rarity,
  COUNT(*) AS total_eliminations,
  SUM(CASE WHEN e.is_headshot THEN 1 ELSE 0 END) AS headshot_eliminations,
  ROUND(SUM(CASE WHEN e.is_headshot THEN 1 ELSE 0 END) / COUNT(*), 4) AS headshot_rate,
  ROUND(AVG(e.distance_meters), 2) AS average_distance_m,
  COUNT(DISTINCT e.eliminator_player_id) AS unique_eliminators,
  COUNT(DISTINCT e.match_id) AS matches_seen
FROM elimination_events e
JOIN matches m
  ON e.match_id = m.match_id
JOIN seasons s
  ON m.season_id = s.season_id
JOIN playlists p
  ON m.playlist_id = p.playlist_id
JOIN item_variants iv
  ON e.item_variant_id = iv.item_variant_id
JOIN items i
  ON iv.item_id = i.item_id
WHERE
  i.item_category = 'Weapon'
  AND e.is_full_elimination = TRUE
GROUP BY
  s.season_id,
  s.season_name,
  p.playlist_id,
  p.playlist_name,
  iv.item_variant_id,
  i.item_name,
  iv.variant_name,
  iv.rarity;

CREATE VIEW v_player_rivalries AS
SELECT
  rivalry_base.season_id,
  rivalry_base.season_name,
  rivalry_base.player_low_id,
  low_player.display_name AS player_low_name,
  rivalry_base.player_high_id,
  high_player.display_name AS player_high_name,
  SUM(
    CASE
      WHEN rivalry_base.eliminator_player_id = rivalry_base.player_low_id
       AND rivalry_base.eliminated_player_id = rivalry_base.player_high_id
      THEN 1 ELSE 0
    END
  ) AS low_eliminated_high_count,
  SUM(
    CASE
      WHEN rivalry_base.eliminator_player_id = rivalry_base.player_high_id
       AND rivalry_base.eliminated_player_id = rivalry_base.player_low_id
      THEN 1 ELSE 0
    END
  ) AS high_eliminated_low_count,
  COUNT(*) AS total_encounters,
  (
    SELECT latest_match.match_id
    FROM elimination_events latest_event
    JOIN matches latest_match
      ON latest_event.match_id = latest_match.match_id
    WHERE
      latest_match.season_id = rivalry_base.season_id
      AND latest_event.is_full_elimination = TRUE
      AND latest_event.eliminator_player_id IS NOT NULL
      AND latest_event.eliminated_player_id IS NOT NULL
      AND latest_event.eliminator_player_id <> latest_event.eliminated_player_id
      AND LEAST(latest_event.eliminator_player_id, latest_event.eliminated_player_id) = rivalry_base.player_low_id
      AND GREATEST(latest_event.eliminator_player_id, latest_event.eliminated_player_id) = rivalry_base.player_high_id
    ORDER BY latest_match.started_at DESC, latest_event.event_time_seconds DESC
    LIMIT 1
  ) AS latest_match_id,
  (
    SELECT latest_event.event_time_seconds
    FROM elimination_events latest_event
    JOIN matches latest_match
      ON latest_event.match_id = latest_match.match_id
    WHERE
      latest_match.season_id = rivalry_base.season_id
      AND latest_event.is_full_elimination = TRUE
      AND latest_event.eliminator_player_id IS NOT NULL
      AND latest_event.eliminated_player_id IS NOT NULL
      AND latest_event.eliminator_player_id <> latest_event.eliminated_player_id
      AND LEAST(latest_event.eliminator_player_id, latest_event.eliminated_player_id) = rivalry_base.player_low_id
      AND GREATEST(latest_event.eliminator_player_id, latest_event.eliminated_player_id) = rivalry_base.player_high_id
    ORDER BY latest_match.started_at DESC, latest_event.event_time_seconds DESC
    LIMIT 1
  ) AS latest_event_time_seconds,
  (
    SELECT latest_event.eliminator_player_id
    FROM elimination_events latest_event
    JOIN matches latest_match
      ON latest_event.match_id = latest_match.match_id
    WHERE
      latest_match.season_id = rivalry_base.season_id
      AND latest_event.is_full_elimination = TRUE
      AND latest_event.eliminator_player_id IS NOT NULL
      AND latest_event.eliminated_player_id IS NOT NULL
      AND latest_event.eliminator_player_id <> latest_event.eliminated_player_id
      AND LEAST(latest_event.eliminator_player_id, latest_event.eliminated_player_id) = rivalry_base.player_low_id
      AND GREATEST(latest_event.eliminator_player_id, latest_event.eliminated_player_id) = rivalry_base.player_high_id
    ORDER BY latest_match.started_at DESC, latest_event.event_time_seconds DESC
    LIMIT 1
  ) AS latest_eliminator_id,
  (
    SELECT latest_event.eliminated_player_id
    FROM elimination_events latest_event
    JOIN matches latest_match
      ON latest_event.match_id = latest_match.match_id
    WHERE
      latest_match.season_id = rivalry_base.season_id
      AND latest_event.is_full_elimination = TRUE
      AND latest_event.eliminator_player_id IS NOT NULL
      AND latest_event.eliminated_player_id IS NOT NULL
      AND latest_event.eliminator_player_id <> latest_event.eliminated_player_id
      AND LEAST(latest_event.eliminator_player_id, latest_event.eliminated_player_id) = rivalry_base.player_low_id
      AND GREATEST(latest_event.eliminator_player_id, latest_event.eliminated_player_id) = rivalry_base.player_high_id
    ORDER BY latest_match.started_at DESC, latest_event.event_time_seconds DESC
    LIMIT 1
  ) AS latest_eliminated_id,
  ROUND(
    ABS(
      SUM(
        CASE
          WHEN rivalry_base.eliminator_player_id = rivalry_base.player_low_id
           AND rivalry_base.eliminated_player_id = rivalry_base.player_high_id
          THEN 1 ELSE 0
        END
      )
      -
      SUM(
        CASE
          WHEN rivalry_base.eliminator_player_id = rivalry_base.player_high_id
           AND rivalry_base.eliminated_player_id = rivalry_base.player_low_id
          THEN 1 ELSE 0
        END
      )
    ) / COUNT(*),
    4
  ) AS balance_gap
FROM (
  SELECT
    s.season_id,
    s.season_name,
    m.match_id,
    m.started_at,
    e.event_time_seconds,
    e.eliminator_player_id,
    e.eliminated_player_id,
    LEAST(e.eliminator_player_id, e.eliminated_player_id) AS player_low_id,
    GREATEST(e.eliminator_player_id, e.eliminated_player_id) AS player_high_id
  FROM elimination_events e
  JOIN matches m
    ON e.match_id = m.match_id
  JOIN seasons s
    ON m.season_id = s.season_id
  WHERE
    e.is_full_elimination = TRUE
    AND e.eliminator_player_id IS NOT NULL
    AND e.eliminated_player_id IS NOT NULL
    AND e.eliminator_player_id <> e.eliminated_player_id
) rivalry_base
JOIN players low_player
  ON rivalry_base.player_low_id = low_player.player_id
JOIN players high_player
  ON rivalry_base.player_high_id = high_player.player_id
GROUP BY
  rivalry_base.season_id,
  rivalry_base.season_name,
  rivalry_base.player_low_id,
  low_player.display_name,
  rivalry_base.player_high_id,
  high_player.display_name;

CREATE VIEW v_outfit_match_results AS
SELECT
  s.season_id,
  s.season_name,
  p.playlist_id,
  p.playlist_name,
  cv.cosmetic_variant_id AS outfit_variant_id,
  c.cosmetic_name AS outfit_name,
  cv.variant_name,
  cv.style_name,
  c.rarity,
  COUNT(*) AS appearances,
  COUNT(DISTINCT pls.player_id) AS unique_players,
  SUM(CASE WHEN mp.is_winner THEN 1 ELSE 0 END) AS wins,
  ROUND(SUM(CASE WHEN mp.is_winner THEN 1 ELSE 0 END) / COUNT(*), 4) AS win_rate,
  ROUND(AVG(mp.placement), 2) AS average_placement,
  ROUND(AVG(mp.eliminations), 2) AS average_eliminations,
  ROUND(AVG(mp.damage_dealt), 2) AS average_damage_dealt
FROM player_loadout_snapshots pls
JOIN match_participants mp
  ON pls.match_id = mp.match_id
 AND pls.player_id = mp.player_id
JOIN matches m
  ON pls.match_id = m.match_id
JOIN seasons s
  ON m.season_id = s.season_id
JOIN playlists p
  ON m.playlist_id = p.playlist_id
JOIN cosmetic_variants cv
  ON pls.outfit_variant_id = cv.cosmetic_variant_id
JOIN cosmetics c
  ON cv.cosmetic_id = c.cosmetic_id
WHERE c.cosmetic_type = 'Outfit'
GROUP BY
  s.season_id,
  s.season_name,
  p.playlist_id,
  p.playlist_name,
  cv.cosmetic_variant_id,
  c.cosmetic_name,
  cv.variant_name,
  cv.style_name,
  c.rarity;
