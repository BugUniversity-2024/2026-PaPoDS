# JC2504 Fortnite Database Project

This folder contains a complete working draft for the JC2504 database coursework.

## Contents

- `sql/01_create_tables.sql`: MySQL database and table creation.
- `sql/02_insert_data.sql`: sample records for every table.
- `sql/03_create_views.sql`: required virtual tables for Assignments 5-7.
- `sql/04_sample_queries.sql`: sample SQL queries for Assignments 5-7.
- `sql/full_dump.sql`: convenience loader for the SQL setup and sample query files.
- `xml/fortnite.xml`: XML data model populated with the same sample records plus derived virtual-table rows.
- `xml/fortnite.xsd`: XML validation schema.
- `xquery/*.xq`: XQueries equivalent to the SQL sample queries.
- `diagrams/*.puml`: PlantUML source for conceptual/logical/view diagrams.
- `docs/answer_sheet_notes.md`: text notes that can be adapted into the answer sheet.

## Run Order

In phpMyAdmin, import these files one by one in this order:

```sql
01_create_tables.sql
02_insert_data.sql
03_create_views.sql
04_sample_queries.sql
```

From the MySQL command line, run `full_dump.sql` from inside the `sql` directory, or run the same four files manually. If your XAMPP MySQL is configured on a non-default port, pass that port explicitly, for example `--host=127.0.0.1 --port=3316`. In BaseX, run the query files from the `xquery` directory so that `../xml/fortnite.xml` resolves correctly.

The XML model includes the base logical tables and the three derived virtual-table sections for Assignments 5-7:

- `weaponEffectivenessView`
- `playerRivalriesView`
- `outfitMatchResultsView`

## Note on Assignment 7

The Assignment 7 brief repeats a rivalry query from Assignment 6. This project interprets that repeated line as an outfit-performance query: outfits whose win rate is closest to 50/50 with sample size greater than 2.
