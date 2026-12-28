# ECS519U Database Systems Coursework: COP Climate Database

A MySQL database for demonstrating how COP (Conference of the Parties) could collect and query data about countries, climate events and issues, climate indicators, communities and climate action.

**Target DBMS:** MySQL 8

## Team

- Alex Razlog
- Ivan Ivanov
- Srinidhi Disha Vuppala

## Repository contents

| File | Purpose |
|---|---|
| `Coursework.sql` | The full SQL script (schema, data, queries). This is the file we submit. |
| `README.md` | This file |

## The database

The model covers three areas:

- **COP:** countries, topics (a generalisation of events and issues), organisations, funding
- **Climate change:** climate information (temperature, sea level, pollution, emissions)
- **Action:** actions taken, the issues they address, and the countries involved

It is designed to help answer questions such as:

1. Which countries are most vulnerable to climate impacts?
2. Where are the most disadvantaged communities?
3. What action improves local resilience?

### Tables

- Core: `Country`, `ClimateInformation`, `Community`, `Organisation`, `Action`, `Funding`
- Generalisation: `Topic` (supertype), `Event` and `Issue` (subtypes). Disjoint and total.
- Link tables: `Country_Topic`, `Organisation_Country`, `Action_Issue`, `Action_Country`

### Script structure

1. Schema creation
2. Data (INSERT statements)
3. Basic queries
4. Medium queries
5. Advanced queries

## Running the script

You need [Docker Desktop](https://www.docker.com/products/docker-desktop/) installed and running.

**1. Start a MySQL container (first time only):**

```
docker run --name cop-mysql -e MYSQL_ROOT_PASSWORD=password -e MYSQL_DATABASE=cop -p 3306:3306 -d mysql:8
```

Wait about 30 seconds for MySQL to start.

**2. Run the script**

Windows PowerShell:
```
Get-Content Coursework.sql | docker exec -i cop-mysql mysql -uroot -ppassword cop
```

Mac / Linux / Git Bash:
```
docker exec -i cop-mysql mysql -uroot -ppassword cop < Coursework.sql
```

The script starts by dropping any existing tables, so it can be re-run safely. No output other than a password warning means it ran cleanly.

**3. Explore the data (optional):**

```
docker exec -it cop-mysql mysql -uroot -ppassword cop
```

**Starting completely fresh:**

```
docker rm -f cop-mysql
```

then repeat step 1.

> Note: VS Code's SQL Server (mssql) extension may show red squiggles on MySQL-specific syntax. These can be ignored. Run the script in the terminal as above.

## Team workflow

- `main` always holds a version of the script that runs cleanly on a fresh database.
- Work on your own branch (e.g. `name/feature`), then open a pull request into `main`.
- Before merging, test the script on a fresh container (see above).
- Update `main` before starting new work: `git checkout main` then `git pull`.

## Conventions

- Table names are `PascalCase` and singular (e.g. `Country`, `ClimateInformation`). Table names are case-sensitive in Docker/Linux, so keep spelling identical everywhere.
- Primary keys are named `<table>ID` (e.g. `countryID`).
- Create parent tables before tables that reference them; the `DROP TABLE` list at the top of the script runs in the opposite order.

## Submission checklist

- [x] `Coursework.sql` with `-- Target DBMS: MySQL` at the top
- [x] Runs on a fresh database with no errors
- [x] At least 5 tables, with constraints and a generalisation
- [x] At least 10 rows per table, no table over 50 rows
- [ ] 3 basic, 3 medium and 4 advanced queries
- [ ] 6-page PDF (title and contributions, schema and data, queries and limitations, mapping, normalisation, GenAI declaration and reflection)
