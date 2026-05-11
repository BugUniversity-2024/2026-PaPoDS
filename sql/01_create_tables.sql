DROP DATABASE IF EXISTS jc2504_fortnite;
CREATE DATABASE jc2504_fortnite
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE jc2504_fortnite;

SET FOREIGN_KEY_CHECKS = 0;
DROP VIEW IF EXISTS v_outfit_match_results;
DROP VIEW IF EXISTS v_player_rivalries;
DROP VIEW IF EXISTS v_weapon_effectiveness;
DROP TABLE IF EXISTS player_season_stats;
DROP TABLE IF EXISTS player_rank_history;
DROP TABLE IF EXISTS elimination_events;
DROP TABLE IF EXISTS inventory_events;
DROP TABLE IF EXISTS item_season_availability;
DROP TABLE IF EXISTS item_variants;
DROP TABLE IF EXISTS items;
DROP TABLE IF EXISTS player_loadout_snapshots;
DROP TABLE IF EXISTS player_cosmetic_ownership;
DROP TABLE IF EXISTS cosmetic_variants;
DROP TABLE IF EXISTS cosmetics;
DROP TABLE IF EXISTS match_participants;
DROP TABLE IF EXISTS teams;
DROP TABLE IF EXISTS matches;
DROP TABLE IF EXISTS players;
DROP TABLE IF EXISTS playlists;
DROP TABLE IF EXISTS seasons;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE seasons (
  season_id INT PRIMARY KEY,
  chapter_no INT NOT NULL,
  season_no INT NOT NULL,
  season_name VARCHAR(80) NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  map_version VARCHAR(40) NOT NULL,
  CHECK (chapter_no > 0),
  CHECK (season_no > 0),
  CHECK (end_date >= start_date)
) ENGINE=InnoDB;

CREATE TABLE playlists (
  playlist_id INT PRIMARY KEY,
  playlist_name VARCHAR(80) NOT NULL UNIQUE,
  mode_name ENUM('Solo', 'Duo', 'Trio', 'Squad') NOT NULL,
  team_size INT NOT NULL,
  build_enabled BOOLEAN NOT NULL,
  ranked_enabled BOOLEAN NOT NULL,
  max_players INT NOT NULL DEFAULT 100,
  CHECK (team_size IN (1, 2, 3, 4)),
  CHECK (max_players BETWEEN 2 AND 100)
) ENGINE=InnoDB;

CREATE TABLE players (
  player_id INT PRIMARY KEY,
  display_name VARCHAR(60) NOT NULL UNIQUE,
  region VARCHAR(30) NOT NULL,
  account_level INT NOT NULL,
  platform ENUM('PC', 'PlayStation', 'Xbox', 'Switch', 'Mobile') NOT NULL,
  created_at DATE NOT NULL,
  CHECK (account_level >= 1)
) ENGINE=InnoDB;

CREATE TABLE matches (
  match_id INT PRIMARY KEY,
  season_id INT NOT NULL,
  playlist_id INT NOT NULL,
  started_at DATETIME NOT NULL,
  ended_at DATETIME NOT NULL,
  duration_seconds INT NOT NULL,
  player_count INT NOT NULL,
  storm_circle_count INT NOT NULL,
  total_eliminations INT NOT NULL,
  winning_team_id INT NULL,
  CHECK (ended_at > started_at),
  CHECK (duration_seconds > 0),
  CHECK (player_count BETWEEN 2 AND 100),
  CHECK (storm_circle_count >= 0),
  CHECK (total_eliminations >= 0),
  CONSTRAINT fk_matches_season
    FOREIGN KEY (season_id) REFERENCES seasons(season_id)
    ON UPDATE CASCADE,
  CONSTRAINT fk_matches_playlist
    FOREIGN KEY (playlist_id) REFERENCES playlists(playlist_id)
    ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE teams (
  team_id INT PRIMARY KEY,
  match_id INT NOT NULL,
  team_number INT NOT NULL,
  party_name VARCHAR(80) NULL,
  team_placement INT NOT NULL,
  team_eliminations INT NOT NULL DEFAULT 0,
  team_revives INT NOT NULL DEFAULT 0,
  team_reboots INT NOT NULL DEFAULT 0,
  team_materials_used INT NOT NULL DEFAULT 0,
  UNIQUE (match_id, team_number),
  CHECK (team_number > 0),
  CHECK (team_placement > 0),
  CHECK (team_eliminations >= 0),
  CHECK (team_revives >= 0),
  CHECK (team_reboots >= 0),
  CHECK (team_materials_used >= 0),
  CONSTRAINT fk_teams_match
    FOREIGN KEY (match_id) REFERENCES matches(match_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB;

ALTER TABLE matches
  ADD CONSTRAINT fk_matches_winning_team
  FOREIGN KEY (winning_team_id) REFERENCES teams(team_id)
  ON DELETE SET NULL
  ON UPDATE CASCADE;

CREATE TABLE match_participants (
  match_participant_id INT PRIMARY KEY,
  match_id INT NOT NULL,
  player_id INT NOT NULL,
  team_id INT NOT NULL,
  placement INT NOT NULL,
  is_winner BOOLEAN NOT NULL DEFAULT FALSE,
  eliminations INT NOT NULL DEFAULT 0,
  assists INT NOT NULL DEFAULT 0,
  deaths TINYINT NOT NULL DEFAULT 1,
  damage_dealt INT NOT NULL DEFAULT 0,
  damage_taken INT NOT NULL DEFAULT 0,
  accuracy_percent DECIMAL(5,2) NOT NULL DEFAULT 0.00,
  headshots INT NOT NULL DEFAULT 0,
  revives INT NOT NULL DEFAULT 0,
  distance_travelled_m INT NOT NULL DEFAULT 0,
  materials_harvested INT NOT NULL DEFAULT 0,
  materials_used INT NOT NULL DEFAULT 0,
  survival_seconds INT NOT NULL DEFAULT 0,
  UNIQUE (match_id, player_id),
  CHECK (placement > 0),
  CHECK (eliminations >= 0),
  CHECK (assists >= 0),
  CHECK (deaths IN (0, 1)),
  CHECK (damage_dealt >= 0),
  CHECK (damage_taken >= 0),
  CHECK (accuracy_percent BETWEEN 0 AND 100),
  CHECK (headshots >= 0),
  CHECK (revives >= 0),
  CHECK (distance_travelled_m >= 0),
  CHECK (materials_harvested >= 0),
  CHECK (materials_used >= 0),
  CHECK (survival_seconds >= 0),
  CONSTRAINT fk_match_participants_match
    FOREIGN KEY (match_id) REFERENCES matches(match_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT fk_match_participants_player
    FOREIGN KEY (player_id) REFERENCES players(player_id)
    ON UPDATE CASCADE,
  CONSTRAINT fk_match_participants_team
    FOREIGN KEY (team_id) REFERENCES teams(team_id)
    ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE cosmetics (
  cosmetic_id INT PRIMARY KEY,
  cosmetic_name VARCHAR(80) NOT NULL,
  cosmetic_type ENUM('Outfit', 'Back Bling', 'Pickaxe', 'Glider', 'Contrail', 'Wrap', 'Emote', 'Lobby') NOT NULL,
  rarity ENUM('Common', 'Uncommon', 'Rare', 'Epic', 'Legendary', 'Mythic', 'Icon', 'Marvel', 'Gaming Legends') NOT NULL,
  series_name VARCHAR(80) NULL,
  release_date DATE NOT NULL,
  UNIQUE (cosmetic_name, cosmetic_type)
) ENGINE=InnoDB;

CREATE TABLE cosmetic_variants (
  cosmetic_variant_id INT PRIMARY KEY,
  cosmetic_id INT NOT NULL,
  variant_name VARCHAR(80) NOT NULL,
  style_name VARCHAR(80) NOT NULL,
  primary_color VARCHAR(30) NOT NULL,
  secondary_color VARCHAR(30) NULL,
  is_default BOOLEAN NOT NULL DEFAULT TRUE,
  UNIQUE (cosmetic_id, variant_name),
  CONSTRAINT fk_cosmetic_variants_cosmetic
    FOREIGN KEY (cosmetic_id) REFERENCES cosmetics(cosmetic_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE player_cosmetic_ownership (
  ownership_id INT PRIMARY KEY,
  player_id INT NOT NULL,
  cosmetic_id INT NOT NULL,
  unlock_source ENUM('Shop', 'Battle Pass', 'Event', 'Quest', 'Gift') NOT NULL,
  unlock_date DATE NOT NULL,
  purchase_price_vbucks INT NULL,
  battle_pass_level INT NULL,
  UNIQUE (player_id, cosmetic_id),
  CHECK (purchase_price_vbucks IS NULL OR purchase_price_vbucks >= 0),
  CHECK (battle_pass_level IS NULL OR battle_pass_level >= 1),
  CONSTRAINT fk_ownership_player
    FOREIGN KEY (player_id) REFERENCES players(player_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT fk_ownership_cosmetic
    FOREIGN KEY (cosmetic_id) REFERENCES cosmetics(cosmetic_id)
    ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE player_loadout_snapshots (
  loadout_snapshot_id INT PRIMARY KEY,
  match_id INT NOT NULL,
  player_id INT NOT NULL,
  outfit_variant_id INT NOT NULL,
  back_bling_variant_id INT NULL,
  pickaxe_variant_id INT NULL,
  glider_variant_id INT NULL,
  contrail_variant_id INT NULL,
  wrap_variant_id INT NULL,
  emote_variant_id INT NULL,
  snapshot_time DATETIME NOT NULL,
  UNIQUE (match_id, player_id),
  CONSTRAINT fk_loadout_match
    FOREIGN KEY (match_id) REFERENCES matches(match_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT fk_loadout_player
    FOREIGN KEY (player_id) REFERENCES players(player_id)
    ON UPDATE CASCADE,
  CONSTRAINT fk_loadout_outfit
    FOREIGN KEY (outfit_variant_id) REFERENCES cosmetic_variants(cosmetic_variant_id)
    ON UPDATE CASCADE,
  CONSTRAINT fk_loadout_back_bling
    FOREIGN KEY (back_bling_variant_id) REFERENCES cosmetic_variants(cosmetic_variant_id)
    ON UPDATE CASCADE,
  CONSTRAINT fk_loadout_pickaxe
    FOREIGN KEY (pickaxe_variant_id) REFERENCES cosmetic_variants(cosmetic_variant_id)
    ON UPDATE CASCADE,
  CONSTRAINT fk_loadout_glider
    FOREIGN KEY (glider_variant_id) REFERENCES cosmetic_variants(cosmetic_variant_id)
    ON UPDATE CASCADE,
  CONSTRAINT fk_loadout_contrail
    FOREIGN KEY (contrail_variant_id) REFERENCES cosmetic_variants(cosmetic_variant_id)
    ON UPDATE CASCADE,
  CONSTRAINT fk_loadout_wrap
    FOREIGN KEY (wrap_variant_id) REFERENCES cosmetic_variants(cosmetic_variant_id)
    ON UPDATE CASCADE,
  CONSTRAINT fk_loadout_emote
    FOREIGN KEY (emote_variant_id) REFERENCES cosmetic_variants(cosmetic_variant_id)
    ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE items (
  item_id INT PRIMARY KEY,
  item_name VARCHAR(80) NOT NULL UNIQUE,
  item_category ENUM('Weapon', 'Healing', 'Shield', 'Mobility', 'Utility', 'Ammo', 'Resource') NOT NULL,
  base_description VARCHAR(255) NOT NULL,
  is_combat_item BOOLEAN NOT NULL DEFAULT FALSE,
  introduced_season_id INT NULL,
  CONSTRAINT fk_items_introduced_season
    FOREIGN KEY (introduced_season_id) REFERENCES seasons(season_id)
    ON DELETE SET NULL
    ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE item_variants (
  item_variant_id INT PRIMARY KEY,
  item_id INT NOT NULL,
  variant_name VARCHAR(80) NOT NULL,
  rarity ENUM('Common', 'Uncommon', 'Rare', 'Epic', 'Legendary', 'Mythic') NOT NULL,
  damage DECIMAL(6,2) NULL,
  fire_rate DECIMAL(6,2) NULL,
  magazine_size INT NULL,
  reload_time_seconds DECIMAL(5,2) NULL,
  effective_range_m INT NULL,
  special_mechanic VARCHAR(120) NULL,
  UNIQUE (item_id, variant_name, rarity),
  CHECK (damage IS NULL OR damage >= 0),
  CHECK (fire_rate IS NULL OR fire_rate >= 0),
  CHECK (magazine_size IS NULL OR magazine_size >= 0),
  CHECK (reload_time_seconds IS NULL OR reload_time_seconds >= 0),
  CHECK (effective_range_m IS NULL OR effective_range_m >= 0),
  CONSTRAINT fk_item_variants_item
    FOREIGN KEY (item_id) REFERENCES items(item_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE item_season_availability (
  availability_id INT PRIMARY KEY,
  season_id INT NOT NULL,
  item_variant_id INT NOT NULL,
  is_vaulted BOOLEAN NOT NULL DEFAULT FALSE,
  available_from DATE NOT NULL,
  available_to DATE NULL,
  loot_pool_type ENUM('Core', 'Ranked', 'Event', 'Limited Time') NOT NULL DEFAULT 'Core',
  UNIQUE (season_id, item_variant_id),
  CHECK (available_to IS NULL OR available_to >= available_from),
  CONSTRAINT fk_availability_season
    FOREIGN KEY (season_id) REFERENCES seasons(season_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT fk_availability_variant
    FOREIGN KEY (item_variant_id) REFERENCES item_variants(item_variant_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE inventory_events (
  inventory_event_id INT PRIMARY KEY,
  match_id INT NOT NULL,
  player_id INT NOT NULL,
  item_variant_id INT NOT NULL,
  event_time_seconds INT NOT NULL,
  event_type ENUM('PICKUP', 'DROP', 'SWAP', 'CONSUME', 'RECEIVE_FROM_ELIMINATION') NOT NULL,
  source_type ENUM('CHEST', 'FLOOR_LOOT', 'ELIMINATED_PLAYER', 'SUPPLY_DROP', 'NPC', 'STARTING_LOADOUT') NOT NULL,
  slot_number INT NULL,
  ammo_count INT NOT NULL DEFAULT 0,
  quantity INT NOT NULL DEFAULT 1,
  wood_amount INT NOT NULL DEFAULT 0,
  stone_amount INT NOT NULL DEFAULT 0,
  metal_amount INT NOT NULL DEFAULT 0,
  CHECK (event_time_seconds >= 0),
  CHECK (slot_number IS NULL OR slot_number BETWEEN 1 AND 5),
  CHECK (ammo_count >= 0),
  CHECK (quantity >= 0),
  CHECK (wood_amount >= 0),
  CHECK (stone_amount >= 0),
  CHECK (metal_amount >= 0),
  CONSTRAINT fk_inventory_match
    FOREIGN KEY (match_id) REFERENCES matches(match_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT fk_inventory_player
    FOREIGN KEY (player_id) REFERENCES players(player_id)
    ON UPDATE CASCADE,
  CONSTRAINT fk_inventory_item_variant
    FOREIGN KEY (item_variant_id) REFERENCES item_variants(item_variant_id)
    ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE elimination_events (
  elimination_id INT PRIMARY KEY,
  match_id INT NOT NULL,
  eliminator_player_id INT NULL,
  eliminated_player_id INT NOT NULL,
  assist_player_id INT NULL,
  item_variant_id INT NULL,
  event_time_seconds INT NOT NULL,
  damage_cause ENUM('Weapon', 'Fall', 'Storm', 'Explosive', 'Fire', 'Vehicle', 'Other') NOT NULL,
  distance_meters DECIMAL(7,2) NULL,
  is_headshot BOOLEAN NOT NULL DEFAULT FALSE,
  is_knockdown BOOLEAN NOT NULL DEFAULT FALSE,
  is_full_elimination BOOLEAN NOT NULL DEFAULT TRUE,
  CHECK (event_time_seconds >= 0),
  CHECK (distance_meters IS NULL OR distance_meters >= 0),
  CHECK (eliminator_player_id IS NULL OR eliminator_player_id <> eliminated_player_id),
  CONSTRAINT fk_elimination_match
    FOREIGN KEY (match_id) REFERENCES matches(match_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT fk_elimination_eliminator
    FOREIGN KEY (eliminator_player_id) REFERENCES players(player_id)
    ON DELETE SET NULL
    ON UPDATE CASCADE,
  CONSTRAINT fk_elimination_eliminated
    FOREIGN KEY (eliminated_player_id) REFERENCES players(player_id)
    ON UPDATE CASCADE,
  CONSTRAINT fk_elimination_assist
    FOREIGN KEY (assist_player_id) REFERENCES players(player_id)
    ON DELETE SET NULL
    ON UPDATE CASCADE,
  CONSTRAINT fk_elimination_item_variant
    FOREIGN KEY (item_variant_id) REFERENCES item_variants(item_variant_id)
    ON DELETE SET NULL
    ON UPDATE CASCADE,
  INDEX idx_elimination_pair (eliminator_player_id, eliminated_player_id),
  INDEX idx_elimination_match_time (match_id, event_time_seconds)
) ENGINE=InnoDB;

CREATE TABLE player_rank_history (
  rank_history_id INT PRIMARY KEY,
  player_id INT NOT NULL,
  season_id INT NOT NULL,
  playlist_id INT NOT NULL,
  match_id INT NULL,
  rank_tier ENUM('Bronze', 'Silver', 'Gold', 'Platinum', 'Diamond', 'Elite', 'Champion', 'Unreal') NOT NULL,
  division_no INT NOT NULL,
  rating_before INT NOT NULL,
  rating_after INT NOT NULL,
  rating_change INT NOT NULL,
  CHECK (division_no BETWEEN 1 AND 3),
  CONSTRAINT fk_rank_player
    FOREIGN KEY (player_id) REFERENCES players(player_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT fk_rank_season
    FOREIGN KEY (season_id) REFERENCES seasons(season_id)
    ON UPDATE CASCADE,
  CONSTRAINT fk_rank_playlist
    FOREIGN KEY (playlist_id) REFERENCES playlists(playlist_id)
    ON UPDATE CASCADE,
  CONSTRAINT fk_rank_match
    FOREIGN KEY (match_id) REFERENCES matches(match_id)
    ON DELETE SET NULL
    ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE player_season_stats (
  season_stat_id INT PRIMARY KEY,
  player_id INT NOT NULL,
  season_id INT NOT NULL,
  playlist_id INT NOT NULL,
  matches_played INT NOT NULL,
  wins INT NOT NULL,
  top10_finishes INT NOT NULL,
  total_eliminations INT NOT NULL,
  total_deaths INT NOT NULL,
  average_placement DECIMAL(5,2) NOT NULL,
  win_rate DECIMAL(6,4) NOT NULL,
  kd_ratio DECIMAL(6,2) NOT NULL,
  UNIQUE (player_id, season_id, playlist_id),
  CHECK (matches_played >= 0),
  CHECK (wins >= 0),
  CHECK (top10_finishes >= 0),
  CHECK (total_eliminations >= 0),
  CHECK (total_deaths >= 0),
  CHECK (average_placement >= 0),
  CHECK (win_rate BETWEEN 0 AND 1),
  CHECK (kd_ratio >= 0),
  CONSTRAINT fk_season_stats_player
    FOREIGN KEY (player_id) REFERENCES players(player_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT fk_season_stats_season
    FOREIGN KEY (season_id) REFERENCES seasons(season_id)
    ON UPDATE CASCADE,
  CONSTRAINT fk_season_stats_playlist
    FOREIGN KEY (playlist_id) REFERENCES playlists(playlist_id)
    ON UPDATE CASCADE
) ENGINE=InnoDB;
