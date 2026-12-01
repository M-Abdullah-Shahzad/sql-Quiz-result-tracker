# SQL Quiz Result Tracker

![Database](https://img.shields.io/badge/Database-MySQL-blue?logo=mysql) ![SQL](https://img.shields.io/badge/Focus-JOINs%20%7C%20GROUP%20BY-success)

A MySQL database project for managing and analysing student quiz results. The SQL script demonstrates schema setup, sample data and reporting queries for student performance, subject-wise results, teacher analytics and quiz statistics.

## Features
- Database and table creation.
- Sample record insertion.
- Relational queries using **JOIN**.
- Aggregations using **COUNT**, **AVG**, **SUM** and **GROUP BY**.
- Student, subject, teacher and quiz reporting.

## Query workflow

```mermaid
flowchart TD
 A[SQL setup script] --> B[Create schema and tables]
 B --> C[Insert sample data]
 C --> D[Join related records]
 D --> E[Aggregate and group]
 E --> F[Student performance]
 E --> G[Subject and teacher reports]
 E --> H[Quiz statistics]
```

## Repository contents
- `Quiz Result tracker.sql` — schema, sample data and queries.

## Requirements
- MySQL Server 8.x or compatible MySQL installation.
- MySQL Workbench or MySQL CLI.

## Install and run
```bash
git clone https://github.com/M-Abdullah-Shahzad/sql-Quiz-result-tracker.git
cd sql-Quiz-result-tracker
```

Start MySQL, then execute the script in MySQL Workbench, or use:

```bash
mysql -u YOUR_USERNAME -p < "Quiz Result tracker.sql"
```

Replace `YOUR_USERNAME` with your local MySQL user. Inspect the selected schema and run the reporting SELECT statements. Use a disposable development database when experimenting with DDL or DELETE statements.

## Validation / test cases

| Test | Expected result |
|---|---|
| Execute script | DDL and inserts complete without SQL errors |
| Inspect schema | Expected tables appear |
| Read sample data | Inserted records can be queried |
| JOIN check | Related student/quiz/subject/teacher rows combine correctly |
| Aggregate check | Counts and averages match a hand-checked sample |
| Empty filter | No-match queries return an empty result, not misleading totals |

These are recommended SQL validation scenarios; no automated test runner is documented.

## Concepts demonstrated
**DDL** for schema objects; **DML** for sample inserts; **SELECT** for reporting; **JOINs** for relationships; **aggregate functions** and grouping for analytics.

## Improvements
Add an ER diagram, explicit foreign keys and uniqueness constraints, indexes for frequent joins, and repeatable seed/reset scripts.

## License
No license is declared.
