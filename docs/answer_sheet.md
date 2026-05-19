# JC2504 Fortnite Database Coursework Answer Sheet

## Assignment 1: Conceptual Design

The conceptual design models Fortnite Battle Royale gameplay around players, seasons, playlists, matches, teams, match participation, cosmetics, item variants, inventory events, eliminations, ranked history, and seasonal aggregate statistics.

Every entity has at least four attributes. The design supports the required gameplay areas: character personalisation, match metadata, per-match performance, item and variation catalogues, inventory and loot acquisition, combat interactions, team dynamics, progression and ownership, ranked history, and longer-term player statistics.

Screenshot to attach:

- Conceptual UML diagram generated from `diagrams/conceptual_design.puml`.

### Evidence Screenshot

![Conceptual UML design](../diagrams/conceptual_design.png)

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

### Evidence Screenshot

![Logical relational design](../diagrams/logical_design.png)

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
- Optional extra: outfits whose win rate is closest to 50/50, with sample size greater than 2.

Note: the second query task in Assignment 7 was confirmed by the lecturer to be a mistake in the group assignment brief and will be ignored with no penalty. The optional extra query shown here is included only as additional evidence that the outfit result view can support further analysis.

Screenshots to attach:

- SQL used to create `v_outfit_match_results`.
- Assignment 7 Query 1 from `sql/04_sample_queries.sql`.
- Result table for Assignment 7 Query 1.
- Optional extra query and result, if space allows.

### Evidence Screenshots

**SQL used to create `v_outfit_match_results`**

![SHOW CREATE VIEW v_outfit_match_results](../snapshots/A7_show_create_view_outfit.png)

**Browse result for `v_outfit_match_results`**

![v_outfit_match_results browse result](../snapshots/A7_v_outfit_match_results_browse.png)

**Assignment 7 Query 1 result**

![Assignment 7 query 1 phpMyAdmin result](../snapshots/A7_query1_phpmyadmin_result.png)

**Assignment 7 Query 2 result**

This screenshot is optional because the lecturer confirmed that Assignment 7's second query task is ignored with no penalty.

![Assignment 7 query 2 phpMyAdmin result](../snapshots/A7_query2_phpmyadmin_result.png)

## Assignment 8: XML Data Model and Validation

XML file: `xml/fortnite.xml`

Validation file: `xml/fortnite.xsd`

The XML model uses a relation-like structure that mirrors the logical database schema. The root element is `fortniteDatabase`; each base table is represented by a top-level collection element such as `players`, `matches`, `matchParticipants`, `itemVariants`, and `eliminationEvents`. Individual records are represented as child elements with primary-key and foreign-key values stored as attributes where this keeps references concise.

The XML document contains the same base records inserted by `sql/02_insert_data.sql`, including:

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

The XML model also includes the three virtual tables created for Assignments 5-7 as derived XML sections:

- `weaponEffectivenessView`
- `playerRivalriesView`
- `outfitMatchResultsView`

These derived sections are populated from the same base records as the SQL views, so the XML mirrors the SQL view results rather than inventing a separate data set. Their row counts match the SQL virtual tables:

| XML derived section | SQL view | Rows |
| --- | --- | ---: |
| `weaponEffectivenessView` | `v_weapon_effectiveness` | 30 |
| `playerRivalriesView` | `v_player_rivalries` | 24 |
| `outfitMatchResultsView` | `v_outfit_match_results` | 30 |

Representative base-table XML records:

```xml
<player player_id="1">
  <display_name>NovaFox</display_name>
  <region>EU</region>
  <account_level>128</account_level>
  <platform>PC</platform>
  <created_at>2022-03-18</created_at>
</player>

<match match_id="1001" season_id="1" playlist_id="1" winning_team_id="101">
  <started_at>2024-09-03T18:00:00</started_at>
  <ended_at>2024-09-03T18:21:00</ended_at>
  <duration_seconds>1260</duration_seconds>
  <player_count>8</player_count>
  <storm_circle_count>8</storm_circle_count>
  <total_eliminations>7</total_eliminations>
</match>
```

Representative virtual-table XML records:

```xml
<weaponEffectiveness season_id="1" playlist_id="2" item_variant_id="102">
  <season_name>Chapter 5 Season 4: Absolute Doom</season_name>
  <playlist_name>Duos Build Unranked</playlist_name>
  <weapon_name>Assault Rifle</weapon_name>
  <variant_name>Epic Assault Rifle</variant_name>
  <rarity>Epic</rarity>
  <total_eliminations>2</total_eliminations>
  <headshot_eliminations>2</headshot_eliminations>
  <headshot_rate>1.0000</headshot_rate>
  <average_distance_m>67.25</average_distance_m>
  <unique_eliminators>2</unique_eliminators>
  <matches_seen>1</matches_seen>
</weaponEffectiveness>

<playerRivalry season_id="2" player_low_id="1" player_high_id="2">
  <season_name>Chapter 6 Season 1: Hunters</season_name>
  <player_low_name>NovaFox</player_low_name>
  <player_high_name>RiftQueen</player_high_name>
  <low_eliminated_high_count>1</low_eliminated_high_count>
  <high_eliminated_low_count>1</high_eliminated_low_count>
  <total_encounters>2</total_encounters>
  <latest_match_id>1005</latest_match_id>
  <latest_event_time_seconds>200</latest_event_time_seconds>
  <latest_eliminator_id>1</latest_eliminator_id>
  <latest_eliminated_id>2</latest_eliminated_id>
  <balance_gap>0.0000</balance_gap>
</playerRivalry>

<outfitMatchResult season_id="2" playlist_id="3" outfit_variant_id="103">
  <season_name>Chapter 6 Season 1: Hunters</season_name>
  <playlist_name>Squads Zero Build Ranked</playlist_name>
  <outfit_name>Lynx</outfit_name>
  <variant_name>Black</variant_name>
  <style_name>Black Lynx</style_name>
  <rarity>Legendary</rarity>
  <appearances>2</appearances>
  <unique_players>2</unique_players>
  <wins>1</wins>
  <win_rate>0.5000</win_rate>
  <average_placement>1.50</average_placement>
  <average_eliminations>0.50</average_eliminations>
  <average_damage_dealt>319.50</average_damage_dealt>
</outfitMatchResult>
```

The XSD file defines both the base logical-table sections and the three derived view sections. For example, the derived view definitions include required key attributes and typed metric elements:

```xml
<xs:element name="weaponEffectivenessView">
  <xs:complexType>
    <xs:sequence>
      <xs:element name="weaponEffectiveness" maxOccurs="unbounded">
        <xs:complexType>
          <xs:sequence>
            <xs:element name="season_name" type="xs:string"/>
            <xs:element name="playlist_name" type="xs:string"/>
            <xs:element name="weapon_name" type="xs:string"/>
            <xs:element name="total_eliminations" type="xs:nonNegativeInteger"/>
            <xs:element name="headshot_rate" type="xs:decimal"/>
          </xs:sequence>
          <xs:attribute name="season_id" type="xs:positiveInteger" use="required"/>
          <xs:attribute name="playlist_id" type="xs:positiveInteger" use="required"/>
          <xs:attribute name="item_variant_id" type="xs:positiveInteger" use="required"/>
        </xs:complexType>
      </xs:element>
    </xs:sequence>
  </xs:complexType>
</xs:element>
```

The XML document validates successfully against the schema with:

```bash
xmllint --noout --schema xml/fortnite.xsd xml/fortnite.xml
```

Expected validation output:

```text
xml/fortnite.xml validates
```

Screenshots to attach:

- XML snippets showing representative base-table records.
- XML snippets showing the three virtual-table sections.
- XSD snippets defining the base tables and virtual-table sections.
- XML validation success screenshot.

### Evidence Screenshots

The screenshots below show representative parts of the XML and XSD files. The complete `xml/fortnite.xml` and `xml/fortnite.xsd` files are included in the submitted ZIP file, so the full records and schema definitions can be inspected directly.

**Representative XML base records**

![XML base records](../snapshots/A8_xml_base_records.png)

**XML derived virtual-table sections**

![XML derived virtual-table sections](../snapshots/A8_xml_derived_sections.png)

**Representative XSD base-table definitions**

![XSD base-table definitions](../snapshots/A8_xsd_base_sections.png)

**XSD derived virtual-table definitions**

![XSD derived virtual-table definitions](../snapshots/A8_xsd_derived_sections.png)

**XML validation success**

![XML validation success](../snapshots/A8_xml_validation_success.png)

## Assignment 9: XQueries for Assignment 5

XQuery files:

- `xquery/q5_top_weapons_by_eliminations.xq`
- `xquery/q5_top_weapons_by_headshot_rate.xq`

These XQueries reproduce the two SQL queries for `v_weapon_effectiveness` using the XML data model.

Screenshots to attach:

- The final answer sheet should include the full XQuery text.
- BaseX result screenshot for each XQuery.

### XQuery Text Placeholders

Insert the full text of `xquery/q5_top_weapons_by_eliminations.xq` here.

Insert the full text of `xquery/q5_top_weapons_by_headshot_rate.xq` here.

### Evidence Screenshots

The screenshots below show the BaseX execution results for the XQueries that reproduce the Assignment 5 SQL view queries.

**Top weapons by eliminations**

![Q5 top weapons by eliminations result](../snapshots/A9_q5_top_weapons_by_eliminations_result.png)

**Top weapons by headshot rate**

![Q5 top weapons by headshot rate result](../snapshots/A9_q5_top_weapons_by_headshot_rate_result.png)

## Assignment 10: XQueries for Assignment 6

XQuery files:

- `xquery/q6_top_rivals_for_player.xq`
- `xquery/q6_even_rivalries.xq`

These XQueries reproduce the two SQL queries for `v_player_rivalries`, including normalized player pairs, encounter counts, balance gap, and latest interaction details.

Screenshots to attach:

- The final answer sheet should include the full XQuery text.
- BaseX result screenshot for each XQuery.

### XQuery Text Placeholders

Insert the full text of `xquery/q6_top_rivals_for_player.xq` here.

Insert the full text of `xquery/q6_even_rivalries.xq` here.

### Evidence Screenshots

The screenshots below show the BaseX execution results for the XQueries that reproduce the Assignment 6 SQL view queries.

**Top rivals for one player**

![Q6 top rivals for player result](../snapshots/A10_q6_top_rivals_for_player_result.png)

**Balanced rivalries**

![Q6 even rivalries result](../snapshots/A10_q6_even_rivalries_result.png)

## Assignment 11: XQueries for Assignment 7

XQuery files:

- `xquery/q7_top_outfits_by_win_rate.xq`
- `xquery/q7_balanced_outfit_results.xq`

These XQueries reproduce the two SQL queries for `v_outfit_match_results`, including outfit identity, appearance counts, win rates, and performance metrics.

Screenshots to attach:

- The final answer sheet should include the full XQuery text.
- BaseX result screenshot for each XQuery.

### XQuery Text Placeholders

Insert the full text of `xquery/q7_top_outfits_by_win_rate.xq` here.

Insert the full text of `xquery/q7_balanced_outfit_results.xq` here only if including the optional extra query.

### Evidence Screenshots

The screenshots below show the BaseX execution results for the XQueries that reproduce the Assignment 7 SQL view queries.

**Top outfits by win rate**

![Q7 top outfits by win rate result](../snapshots/A11_q7_top_outfits_by_win_rate_result.png)

**Balanced outfit results**

![Q7 balanced outfit results](../snapshots/A11_q7_balanced_outfit_results.png)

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

If your local MySQL instance uses a non-default port, pass it explicitly:

```bash
mysql --user=root --host=127.0.0.1 --port=PORT --execute="source full_dump.sql"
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
