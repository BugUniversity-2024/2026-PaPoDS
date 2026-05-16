# JC2504 Fortnite Database Answer Sheet Notes

## Design Rationale

The database models Fortnite Battle Royale around three analytical paths required by the assessment:

1. Weapon performance by season, playlist, and weapon variant.
2. Player rivalry patterns based on full elimination events.
3. Outfit usage and match outcome statistics.

The schema also covers the wider gameplay requirements: cosmetic ownership and style variants, match metadata, team membership, player match performance, item variants, seasonal vaulting status, inventory events, eliminations, ranked history, and seasonal aggregate statistics.

## Conceptual Design Summary

The main entities are:

- `Player`: game account and platform information.
- `Season`: chapter, season, dates, and map version.
- `Playlist`: Solo/Duo/Squad, Build/Zero Build, Ranked/Unranked settings.
- `Match`: match metadata and aggregate match-level statistics.
- `Team`: match-specific team or party information.
- `MatchParticipant`: per-player performance in a specific match.
- `Cosmetic` and `CosmeticVariant`: cosmetic catalog and selectable styles.
- `PlayerCosmeticOwnership`: cosmetics unlocked or purchased by players.
- `PlayerLoadoutSnapshot`: cosmetics equipped by a player at match time.
- `Item` and `ItemVariant`: weapon and item catalog.
- `ItemSeasonAvailability`: seasonal vaulted/unvaulted state.
- `InventoryEvent`: event-based inventory changes during matches.
- `EliminationEvent`: player eliminations and combat details.
- `PlayerRankHistory`: ranked tier/rating changes by match.
- `PlayerSeasonStats`: longer-term seasonal statistics.

Each entity in the UML design contains at least four attributes.

## Logical Design Summary

The logical schema is implemented in MySQL with primary keys, foreign keys, unique constraints, `ENUM` domains, and `CHECK` constraints for minimum integrity enhancement.

Important relationship choices:

- `MatchParticipant` resolves the many-to-many relationship between `Player` and `Match`.
- `Team` is match-specific, because Fortnite teams are formed per match.
- `PlayerLoadoutSnapshot` stores equipped cosmetics at match time, so Outfit analysis is historically accurate.
- `EliminationEvent` stores both eliminator and eliminated player IDs, plus the item variant used.
- `ItemSeasonAvailability` separates item identity from seasonal vaulting and loot-pool availability.

## Assignment 5: Weapon Effectiveness View

View name: `v_weapon_effectiveness`

Aggregation level:

```text
season + playlist + weapon variant
```

Metrics:

- `total_eliminations`
- `headshot_eliminations`
- `headshot_rate`
- `average_distance_m`
- `unique_eliminators`
- `matches_seen`

Only full eliminations caused by items whose category is `Weapon` are included.

## Assignment 6: Player Rivalries View

View name: `v_player_rivalries`

Aggregation level:

```text
season + normalized player pair
```

The pair is normalized using the lower and higher player IDs, so the same rivalry does not appear twice as both A-B and B-A.

Metrics:

- `low_eliminated_high_count`
- `high_eliminated_low_count`
- `total_encounters`
- `latest_match_id`
- `latest_event_time_seconds`
- `latest_eliminator_id`
- `latest_eliminated_id`
- `balance_gap`

Only full eliminations are included.

## Assignment 7: Outfit Results View

View name: `v_outfit_match_results`

Aggregation level:

```text
season + playlist + outfit variant
```

Metrics:

- `appearances`
- `unique_players`
- `wins`
- `win_rate`
- `average_placement`
- `average_eliminations`
- `average_damage_dealt`

The view joins `PlayerLoadoutSnapshot` to `MatchParticipant` using both `match_id` and `player_id`.

The assignment text repeats the rivalry query from Assignment 6 as the second query for Assignment 7. Since Assignment 7 concerns Outfit performance, this solution interprets the second query as finding outfits with win rates closest to 50/50 and a sample size greater than 2.

The second outfit query reads from `v_outfit_match_results` and regroups rows by season and outfit variant across playlists. This keeps the view at the required season + playlist + outfit level while allowing the query-level sample size to be greater than 2.

## XML and XQuery

The XML file uses a relation-like structure rather than deeply nested objects. This keeps the data model close to the logical schema and makes the XQueries equivalent to the SQL queries.

The XML model also includes the virtual tables required by Assignments 5-7 as derived sections:

- `weaponEffectivenessView`
- `playerRivalriesView`
- `outfitMatchResultsView`

These sections are populated from the same base records used in the SQL dump, so the XML validation file covers both the logical base tables and the analytical virtual-table outputs.

Files:

- `xml/fortnite.xml`
- `xml/fortnite.xsd`
- `xquery/q5_top_weapons_by_eliminations.xq`
- `xquery/q5_top_weapons_by_headshot_rate.xq`
- `xquery/q6_top_rivals_for_player.xq`
- `xquery/q6_even_rivalries.xq`
- `xquery/q7_top_outfits_by_win_rate.xq`
- `xquery/q7_balanced_outfit_results.xq`

## How to Run in XAMPP / MySQL

From phpMyAdmin, import the scripts in this order:

```sql
01_create_tables.sql
02_insert_data.sql
03_create_views.sql
04_sample_queries.sql
```

If using the command line from inside the `sql` directory, either run `full_dump.sql` or execute the files manually:

```bash
mysql -u root < 01_create_tables.sql
mysql -u root jc2504_fortnite < 02_insert_data.sql
mysql -u root jc2504_fortnite < 03_create_views.sql
mysql -u root jc2504_fortnite < 04_sample_queries.sql
```

The convenience `full_dump.sql` sources all four files in the same order.

On this XAMPP setup, MySQL is configured on port `3316`, so this command was used successfully from inside the `sql` directory:

```bash
mysql --user=root --host=127.0.0.1 --port=3316 --execute="source full_dump.sql"
```

## Answer Sheet Screenshot Checklist

Use the answer sheet to show both code and results:

- Assignment 1: conceptual UML diagram screenshot.
- Assignment 2: logical UML/relational diagram screenshot.
- Assignment 3: phpMyAdmin or MySQL screenshots showing database tables, primary keys, foreign keys, and constraints.
- Assignment 5: `v_weapon_effectiveness` creation SQL, both sample SQL queries, and both query result screenshots.
- Assignment 6: `v_player_rivalries` creation SQL, both sample SQL queries, and both query result screenshots.
- Assignment 7: `v_outfit_match_results` creation SQL, both sample SQL queries, and both query result screenshots.
- Assignment 8: XML and XSD snippets showing base tables plus the three virtual-table sections, with a validation success screenshot.
- Assignment 9: the two Assignment 5 XQueries and result screenshots.
- Assignment 10: the two Assignment 6 XQueries and result screenshots.
- Assignment 11: the two Assignment 7 XQueries and result screenshots.

## How to Run in BaseX

Open BaseX from the project directory, then run each `.xq` file in the `xquery` directory. The XQueries load:

```xquery
doc("../xml/fortnite.xml")
```

So the relative path assumes the query is executed from the `xquery` folder.
