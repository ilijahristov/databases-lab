# databases-lab

PostgreSQL lab project. The database schema, seed data, and queries are kept as
`.sql` files so the whole thing can be version-controlled and rebuilt from
scratch — the live Postgres database and DataGrip's caches are **not** committed.

## Layout

```
.
├── sql/
│   ├── 00_database.sql   # CREATE DATABASE lab6
│   ├── 01_schema.sql     # table definitions (DDL)
│   └── 02_seed.sql       # sample / seed data
├── queries/
│   └── console.sql       # ad-hoc queries you run in the DataGrip console
└── README.md
```

## Rebuild the database from scratch

Requires PostgreSQL running on `localhost:5432` (user `postgres`).

```bash
# 1. Create the database (connect to the default `postgres` db)
psql -h localhost -U postgres -d postgres -f sql/00_database.sql

# 2. Create tables, then load seed data (connect to lab6)
psql -h localhost -U postgres -d lab6 -f sql/01_schema.sql
psql -h localhost -U postgres -d lab6 -f sql/02_seed.sql
```

## Export the current database back to SQL

To re-dump the live database after making changes in DataGrip (so the `.sql`
files stay in sync), use `pg_dump`:

```bash
# Schema only
pg_dump -h localhost -U postgres -d lab6 --schema-only --no-owner --no-privileges -f sql/01_schema.sql

# Data only
pg_dump -h localhost -U postgres -d lab6 --data-only --no-owner --inserts -f sql/02_seed.sql
```

## Notes

- `sql/` is the source of truth for the schema, not the running database.
- Queries you run in the DataGrip console live only in DataGrip's history cache
  (`~/Library/Application Support/JetBrains/DataGrip*/consoles/`). Copy anything
  worth keeping into `queries/` so it gets committed.
