# Hucha: 78 SQL exercises

A set of 78 MySQL 8 exercises on a sample database, `hucha_sql`. Each exercise is one `.sql` file with a header that gives its date and source.

## Source and license

The exercise topics follow [jadebono/hundred_sql_exercises](https://github.com/jadebono/hundred_sql_exercises), which is released under the MIT License. The queries and the sample schema are original.

## Setup

Create the sample database first:

```bash
mysql -u root -p < 00-esquema.sql
```

Run any exercise against it:

```bash
mysql -u root -p hucha_sql < 01-select-todos-los-empleados.sql
```

## Contents

The files are numbered 01 to 78 and grouped by topic:

- Basic queries (01 to 20): `SELECT`, filters, sorting and aliases.
- Aggregates (21 to 35): `COUNT`, `SUM`, `AVG`, `GROUP BY` and `HAVING`.
- Joins (36 to 50): inner, left, cross and self joins.
- Subqueries (51 to 60): scalar, `IN`, `EXISTS` and correlated subqueries.
- Set operations and derived tables (61 to 66).
- Views (67 to 68).
- Data manipulation (69 to 78), wrapped in transactions that end with `ROLLBACK`.
