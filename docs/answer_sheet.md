# JC2504 Fortnite Database Coursework Answer Sheet

## Assignment 1: Conceptual Design

The conceptual design models Fortnite Battle Royale gameplay around players, seasons, playlists, matches, teams, match participation, cosmetics, item variants, inventory events, eliminations, ranked history, and seasonal aggregate statistics.

Every entity has at least four attributes. The design supports the required gameplay areas: character personalisation, match metadata, per-match performance, item and variation catalogues, inventory and loot acquisition, combat interactions, team dynamics, progression and ownership, ranked history, and longer-term player statistics.

Screenshot to attach:

- Conceptual UML diagram generated from `diagrams/conceptual_design.puml`.

## Assignment 2: Logical Design

The logical design translates the conceptual entities into relational tables. Primary keys identify each entity, foreign keys enforce relationships, and unique constraints prevent duplicate natural records such as player display names, playlist names, player-match rows, and seasonal item availability rows.

Important mapping decisions:

- `match_participants` resolves the many-to-many relationship between `players` and `matches`.
- `teams` are match-specific, because team membership changes per match.
- `player_loadout_snapshots` stores cosmetics equipped at match time, so outfit analysis is historically accurate.
- `elimination_events` stores both eliminator and eliminated players, plus assist player and item variant where applicable.
- `item_season_availability` separates the item catalogue from seasonal vaulting and loot-pool state.

Screenshot to attach:

- Logical design diagram generated from `diagrams/logical_design.puml`.

## Assignment 3: MySQL Tables and Integrity Enhancement

The MySQL schema is implemented in `sql/01_create_tables.sql`.

Minimum integrity enhancement features used:

- Primary keys on every table.
- Foreign keys between related tables.
- `ON DELETE` and `ON UPDATE` actions where appropriate.
- Unique constraints for natural duplicate prevention.
- `ENUM` domains for controlled categorical values.
- `CHECK` constraints for valid ranges such as non-negative statistics, placement values, and dates.
- Indexes on frequent elimination lookup columns.

Screenshots to attach:

- phpMyAdmin database table list.
- Table structure screenshots showing keys and constraints.
- Foreign-key relationship or designer view screenshot, if available.

### Evidence Screenshots

**Database table list**

![phpMyAdmin table list](../snapshots/A3_phpmyadmin_table_list.png)

**Representative table structures**

![players table structure](../snapshots/A3_players_structure.png)

![matches table structure](../snapshots/A3_matches_structure.png)

![match_participants table structure](../snapshots/A3_match_participants_structure.png)

![elimination_events table structure](../snapshots/A3_elimination_events_structure.png)

![player_loadout_snapshots table structure](../snapshots/A3_player_loadout_snapshots_structure.png)

![item_variants table structure](../snapshots/A3_item_variants_structure.png)

![cosmetic_variants table structure](../snapshots/A3_cosmetic_variants_structure.png)

## Assignment 4: Sample Records

Sample data is inserted by `sql/02_insert_data.sql`. The dataset includes records for every base table and is large enough to run all Assignment 5-7 queries.

Record coverage:

- 2 seasons.
- 3 playlists.
- 8 players.
- 6 matches.
- 28 teams.
- 48 match participants.
- 11 cosmetics and 11 cosmetic variants.
- 8 items and 13 item variants.
- 16 inventory events.
- 35 elimination events.
- Ranked history and seasonal aggregate statistics.

Screenshot to attach:

- phpMyAdmin browse view or successful import output for `sql/02_insert_data.sql`.

### Evidence Screenshot

The full dump execution screenshot demonstrates that table creation, record insertion, view creation, and sample queries can run successfully in MySQL.

![MySQL full dump success](../snapshots/A12_mysql_full_dump_success.png)

## Assignment 5: Weapon Effectiveness Virtual Table

View name: `v_weapon_effectiveness`

SQL file: `sql/03_create_views.sql`

Aggregation level:

```text
season + playlist + weapon variant
```

Metrics included:

- Weapon identity: weapon name, variant name, rarity.
- Usage and performance: total eliminations, headshot eliminations, headshot rate, average distance, unique eliminators, matches seen.

The view only includes full eliminations caused by items whose category is `Weapon`.

Sample SQL queries:

- Top 10 weapons ordered by eliminations, with minimum sample size 2.
- Top 10 high headshot rate weapons, with minimum sample size 2.

Screenshots to attach:

- SQL used to create `v_weapon_effectiveness`.
- Both Assignment 5 SQL queries from `sql/04_sample_queries.sql`.
- Result table for both queries.

### Evidence Screenshots

**Virtual table list**

![phpMyAdmin views list](../snapshots/A5_A7_phpmyadmin_views_list.png)

**SQL used to create `v_weapon_effectiveness`**

![SHOW CREATE VIEW v_weapon_effectiveness](../snapshots/A5_show_create_view_weapon.png)

**Browse result for `v_weapon_effectiveness`**

![v_weapon_effectiveness browse result](../snapshots/A5_v_weapon_effectiveness_browse.png)

**Assignment 5 Query 1 result**

![Assignment 5 query 1 phpMyAdmin result](../snapshots/A5_query1_phpmyadmin_result.png)

**Assignment 5 Query 2 result**

![Assignment 5 query 2 phpMyAdmin result](../snapshots/A5_query2_phpmyadmin_result.png)

## Assignment 6: Player Rivalries Virtual Table

View name: `v_player_rivalries`

SQL file: `sql/03_create_views.sql`

Aggregation level:

```text
season + normalized player pair
```

The pair is normalized with the lower and higher player IDs, so a rivalry between the same two players appears only once rather than as both A-B and B-A.

Metrics included:

- Count of low-ID player eliminating high-ID player.
- Count of high-ID player eliminating low-ID player.
- Total encounters.
- Latest match ID.
- Latest event time.
- Latest eliminator and eliminated player IDs.
- Balance gap for identifying even rivalries.

The view excludes non-full eliminations.

Sample SQL queries:

- Find one player's top 5 rivals by encounter count, with names.
- Find the most even rivalries, with minimum sample size 2.

Screenshots to attach:

- SQL used to create `v_player_rivalries`.
- Both Assignment 6 SQL queries from `sql/04_sample_queries.sql`.
- Result table for both queries.

### Evidence Screenshots

**SQL used to create `v_player_rivalries`**

![SHOW CREATE VIEW v_player_rivalries](../snapshots/A6_show_create_view_rivalries.png)

**Browse result for `v_player_rivalries`**

![v_player_rivalries browse result](../snapshots/A6_v_player_rivalries_browse.png)

**Assignment 6 Query 1 result**

![Assignment 6 query 1 phpMyAdmin result](../snapshots/A6_query1_phpmyadmin_result.png)

**Assignment 6 Query 2 result**

![Assignment 6 query 2 phpMyAdmin result](../snapshots/A6_query2_phpmyadmin_result.png)

## Assignment 7: Outfit Match Results Virtual Table

View name: `v_outfit_match_results`

SQL file: `sql/03_create_views.sql`

Aggregation level:

```text
season + playlist + outfit variant
```

Metrics included:

- Outfit identity: outfit name, variant, style, rarity.
- Usage: appearances and unique players.
- Outcome and performance: wins, win rate, average placement, average eliminations, average damage dealt.

The view links `player_loadout_snapshots` to `match_participants` with both `match_id` and `player_id`, ensuring the equipped outfit is matched to the correct player's match result.

Sample SQL queries:

- Top outfits by win rate, with minimum sample size 2.
- Outfits whose win rate is closest to 50/50, with sample size greater than 2.

Note: the brief repeats the rivalry wording for the second Assignment 7 query. Since Assignment 7 concerns outfit results, this project interprets the repeated line as an outfit-balance query using win rate closeness to 50/50.

Screenshots to attach:

- SQL used to create `v_outfit_match_results`.
- Both Assignment 7 SQL queries from `sql/04_sample_queries.sql`.
- Result table for both queries.

### Evidence Screenshots

**SQL used to create `v_outfit_match_results`**

![SHOW CREATE VIEW v_outfit_match_results](../snapshots/A7_show_create_view_outfit.png)

**Browse result for `v_outfit_match_results`**

![v_outfit_match_results browse result](../snapshots/A7_v_outfit_match_results_browse.png)

**Assignment 7 Query 1 result**

![Assignment 7 query 1 phpMyAdmin result](../snapshots/A7_query1_phpmyadmin_result.png)

**Assignment 7 Query 2 result**

![Assignment 7 query 2 phpMyAdmin result](../snapshots/A7_query2_phpmyadmin_result.png)

## Assignment 8: XML Data Model and Validation

XML file: `xml/fortnite.xml`

Validation file: `xml/fortnite.xsd`

The XML model uses a relation-like structure matching the logical schema. It contains the exact base records inserted by `sql/02_insert_data.sql` and includes derived sections for the three virtual tables:

- `weaponEffectivenessView`
- `playerRivalriesView`
- `outfitMatchResultsView`

These derived sections are populated from the same base records as the SQL views. The XML document validates successfully against `fortnite.xsd`.

Screenshots to attach:

- XML snippets showing representative base-table records.
- XML snippets showing the three virtual-table sections.
- XSD snippets defining the base tables and virtual-table sections.
- XML validation success screenshot.

## Assignment 9: XQueries for Assignment 5

XQuery files:

- `xquery/q5_top_weapons_by_eliminations.xq`
- `xquery/q5_top_weapons_by_headshot_rate.xq`

These XQueries reproduce the two SQL queries for `v_weapon_effectiveness` using the XML data model.

Screenshots to attach:

- Each XQuery.
- Each BaseX result.

## Assignment 10: XQueries for Assignment 6

XQuery files:

- `xquery/q6_top_rivals_for_player.xq`
- `xquery/q6_even_rivalries.xq`

These XQueries reproduce the two SQL queries for `v_player_rivalries`, including normalized player pairs, encounter counts, balance gap, and latest interaction details.

Screenshots to attach:

- Each XQuery.
- Each BaseX result.

## Assignment 11: XQueries for Assignment 7

XQuery files:

- `xquery/q7_top_outfits_by_win_rate.xq`
- `xquery/q7_balanced_outfit_results.xq`

These XQueries reproduce the two SQL queries for `v_outfit_match_results`, including outfit identity, appearance counts, win rates, and performance metrics.

Screenshots to attach:

- Each XQuery.
- Each BaseX result.

## Assignment 12: Run and Test Instructions

MySQL / XAMPP run order:

```sql
01_create_tables.sql
02_insert_data.sql
03_create_views.sql
04_sample_queries.sql
```

From the MySQL command line, run the convenience loader from inside the `sql` directory:

```bash
mysql -u root < full_dump.sql
```

On this XAMPP setup, MySQL is configured on port `3316`, so the verified command is:

```bash
mysql --user=root --host=127.0.0.1 --port=3316 --execute="source full_dump.sql"
```

BaseX run instructions:

Run the `.xq` files from the `xquery` directory so that this relative XML path resolves correctly:

```xquery
doc("../xml/fortnite.xml")
```

Final ZIP contents:

- Answer sheet with all screenshots.
- `sql/` folder.
- `xml/` folder.
- `xquery/` folder.
- `diagrams/` folder.
- `README.md`.

### Evidence Screenshots

**Full SQL dump execution**

![MySQL full dump success](../snapshots/A12_mysql_full_dump_success.png)

**Database object and view row-count summary**

![MySQL summary check](../snapshots/A12_mysql_summary_check.png)
