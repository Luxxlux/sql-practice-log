# SQL Practice Log

My worked exercises and activities while learning SQL, mostly in **PostgreSQL**.
Each file holds the queries I wrote for one book chapter or lab. I note my answers to the book's questions in comments.

The main track is **_SQL for Data Analytics_ (Packt)**, which I'm working through chapter by chapter.
It uses the book's `sqlda` sample database: a vehicle company's customers, products, sales, dealerships, salespeople and marketing emails.

## Repository layout

```
sql-for-data-analytics/   main track: one file per chapter (chNN_topic.sql)
practical-sql/            earlier chapters from "Practical SQL" (teachers, US census data)
university-labs/          MySQL labs from CSCM759 Databases & Web Apps (Swansea University)
_chapter_template.sql     starting point for each new chapter
```

## Progress: _SQL for Data Analytics_

| Ch | File | What I practised |
|----|------|------------------|
| 2 | [ch02_creating_tables.sql](sql-for-data-analytics/ch02_creating_tables.sql) | Inspecting table structure with `\d`; `CREATE TABLE` by hand and with `CREATE TABLE ... AS SELECT` |
| 3 | [ch03_exchanging_data_with_copy.sql](sql-for-data-analytics/ch03_exchanging_data_with_copy.sql) | `COPY` to export tables and query results to CSV and import them back |
| 4 | [ch04_python_database_manipulation.ipynb](sql-for-data-analytics/ch04_python_database_manipulation.ipynb) | Connecting from Python with `psycopg2` and SQLAlchemy; `pandas.read_sql_table`; plotting with matplotlib; writing results back with `to_sql` |
| 5 | [ch05_presenting_data_with_select.sql](sql-for-data-analytics/ch05_presenting_data_with_select.sql) | `SELECT`, aliases and calculated columns, `WHERE` / `IN` / `IS NULL`, `ORDER BY`, `LIMIT` |
| 6 | [ch06_transforming_and_updating_data.sql](sql-for-data-analytics/ch06_transforming_and_updating_data.sql) | `UPDATE` / `DELETE` / `TRUNCATE`, `COALESCE` / `NULLIF`, `ALTER TABLE`, PL/pgSQL functions |
| 7 | [ch07_subqueries_joins_unions.sql](sql-for-data-analytics/ch07_subqueries_joins_unions.sql) | Subqueries, CTEs (`WITH`), inner and outer joins, `UNION` vs `UNION ALL` |
| 8 | [ch08_aggregate_functions.sql](sql-for-data-analytics/ch08_aggregate_functions.sql) | `COUNT` / `SUM` / `AVG` / `MIN` / `MAX`, `GROUP BY`, `HAVING`, medians with `PERCENTILE_CONT` |
| 9 | [ch09_window_functions.sql](sql-for-data-analytics/ch09_window_functions.sql) | `OVER (PARTITION BY ... ORDER BY ...)`, running totals, 7- and 30-day moving windows, `NTILE` deciles |
| 10 | [ch10_performant_sql.sql](sql-for-data-analytics/ch10_performant_sql.sql) | Reading query plans with `EXPLAIN` / `EXPLAIN ANALYZE`; B-tree vs hash indexes and when the planner uses them |
| 11+ | _to do_ | Remaining chapters go here as I finish them |

### Highlights

- **Ch 9, Activity 9:** finds each day's 30-day rolling average of sales, then ranks the days into deciles with chained CTEs and window functions.
- **Ch 10, Activity 10:** compares `EXPLAIN ANALYZE` timings for the same query before and after adding a B-tree index on `sales.customer_id`.
- **Ch 8, Activity 8:** answers business questions (unit sales, revenue by state, states above $10M) with joins, `GROUP BY` and `HAVING`.

## Other practice

**Practical SQL** (`practical-sql/`)
- Ch 3: exploring data with `SELECT`, `DISTINCT`, `ORDER BY` and `WHERE` on a teachers table
- Ch 4: character, number, serial / identity and date-time types
- Ch 5: importing US Census county estimates with `COPY`

**University labs** (`university-labs/`, MySQL)
- Lab 2: `SELECT` queries on a stock-portfolio schema
- Lab 3: creating tables with primary keys, foreign keys and constraints; `ALTER TABLE`; inserting test data

## How I add a new chapter

1. Copy `_chapter_template.sql` to `sql-for-data-analytics/chNN_short_topic.sql`, using a two-digit chapter number and a lowercase topic.
2. Add one `-- Exercise N.x` / `-- Activity N` heading per task. Put the queries under it, and my answers to the book's questions as comments.
3. Add a row to the progress table above.
4. Commit with a message like `Ch 11: complex data types`.

## Running the queries

- PostgreSQL with the `sqlda` database restored from the book's code files, e.g. `psql -U <user> -d sqlda`.
- Some `COPY` statements use absolute paths from my laptop. Change them to a folder on your machine before running.
- The notebook needs `psycopg2`, `sqlalchemy`, `pandas` and `matplotlib`. Put your own connection details in place of the placeholders.
