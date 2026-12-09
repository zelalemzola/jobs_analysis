# Jobs Analysis with SQL

<div align="center">

[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Database-336791?logo=postgresql&logoColor=white)](https://www.postgresql.org/)
[![SQL](https://img.shields.io/badge/Language-SQL-025E8C)](https://www.postgresql.org/docs/)
[![Status](https://img.shields.io/badge/Status-Complete-success.svg)](#)

**A SQL portfolio project analyzing data analyst roles, compensation, skill demand, and remote-work opportunities.**

[Project Structure](#-project-structure) • [Dataset](#-dataset) • [Analysis](#-analysis) • [Setup](#-setup) • [Key SQL Concepts](#-key-sql-concepts)

</div>

---

## About the Project

This project uses PostgreSQL to explore a large job-posting dataset and answer practical career questions for data analysts:

- Which skills are most frequently requested?
- Which skills are associated with the highest salaries?
- What are the highest-paying remote data analyst roles?
- Which skills appear in the strongest combination of demand and compensation?
- Which companies publish the largest volume of listings?

The repository combines data loading scripts, exploratory SQL exercises, and focused analytical queries in a single portfolio-ready workflow.

---

## Architecture

```mermaid
flowchart LR
    CSV["CSV source files"] --> LOAD["PostgreSQL COPY / \copy"]
    LOAD --> DB[("sql_course database")]

    subgraph Dimensions
        JD[("job_postings_fact")]
        CD[("company_dim")]
        SD[("skills_dim")]
        SJ[("skills_job_dim")]
    end

    DB --> JD
    DB --> CD
    DB --> SD
    DB --> SJ

    CD --> JD
    JD --> SJ
    SD --> SJ

    JD --> Q["Analytical SQL queries"]
    CD --> Q
    SD --> Q
    SJ --> Q
    Q --> R["Career insights"]
```

---

## Dataset

The project loads data from four CSV files into PostgreSQL.

> **Dataset note:** `csv_files/job_postings_fact.csv` is intentionally excluded from Git because it exceeds GitHub's 100 MB file limit. Keep a local copy at that path before running the import scripts. It is not included in this repository.

| Table | Purpose | Rows |
|---|---|---:|
| `job_postings_fact` | Central fact table containing job details and salary fields | 787,686 |
| `company_dim` | Company names and profile links | 140,033 |
| `skills_dim` | Skill names and skill categories | 259 |
| `skills_job_dim` | Many-to-many relationship between jobs and skills | 3,669,604 |

### Entity Relationship

```mermaid
erDiagram
    COMPANY_DIM {
        INT company_id PK
        TEXT name
        TEXT link
        TEXT link_google
        TEXT thumbnail
    }

    JOB_POSTINGS_FACT {
        INT job_id PK
        INT company_id FK
        VARCHAR job_title_short
        TEXT job_title
        TEXT job_location
        TEXT job_via
        TEXT job_schedule_type
        BOOLEAN job_work_from_home
        TEXT search_location
        TIMESTAMP job_posted_date
        BOOLEAN job_no_degree_mention
        BOOLEAN job_health_insurance
        TEXT job_country
        TEXT salary_rate
        NUMERIC salary_year_avg
        NUMERIC salary_hour_avg
    }

    SKILLS_DIM {
        INT skill_id PK
        TEXT skills
        TEXT type
    }

    SKILLS_JOB_DIM {
        INT job_id PK,FK
        INT skill_id PK,FK
    }

    COMPANY_DIM ||--o{ JOB_POSTINGS_FACT : publishes
    JOB_POSTINGS_FACT ||--o{ SKILLS_JOB_DIM : requires
    SKILLS_DIM ||--o{ SKILLS_JOB_DIM : mapped_to
```

---

## Analysis

### 1. Top-Demanded Skills

**Question:** Which skills appear most often in data analyst job postings?

**SQL techniques:** Inner joins, `COUNT()`, `GROUP BY`, sorting and `LIMIT`.

📄 [top_demanded_skills.sql](./project_sql/top_demanded_skills.sql)

### 2. Top-Paying Data Analyst Jobs

**Question:** What are the ten highest-paying remote data analyst positions?

**SQL techniques:** Filtering, left joins, `IS NOT NULL`, salary sorting and `LIMIT`.

📄 [top_paying_jobs.sql](./project_sql/top_paying_jobs.sql)

### 3. Skills for Top-Paying Jobs

**Question:** Which skills are required for the highest-paying remote roles?

**SQL techniques:** Common table expressions, joins across three relationship layers and ordered aggregation.

📄 [top_paying_jobs_skill.sql](./project_sql/top_paying_jobs_skill.sql)

### 4. Top-Paying Skills

**Question:** Which skills are associated with the highest average salary for remote data analyst roles?

**SQL techniques:** Salary filtering, joins, `ROUND()`, `AVG()`, grouping and ranking.

📄 [top_paying_skills.sql](./project_sql/top_paying_skills.sql)

### 5. Optimal Skills

**Question:** Which skills offer the strongest combination of market demand and average salary?

**SQL techniques:** Multiple CTEs, inner joins and multi-column ordering.

📄 [top_optimal_skills.sql](./project_sql/top_optimal_skills.sql)

---

## Query Workflow

```mermaid
flowchart TD
    A[Start with job postings] --> B{Filter target role}
    B --> C[Data Analyst]
    C --> D{Choose analysis}

    D --> E[Demand]
    D --> F[Salary]
    D --> G[Remote work]
    D --> H[Top jobs]

    E --> I[Join job-to-skill mapping]
    F --> J[Exclude missing salaries]
    G --> J
    H --> K[Join company dimension]

    I --> L[Group and count skills]
    J --> M[Calculate average salary]
    K --> N[Rank jobs by salary]

    L --> O[Rank market demand]
    M --> P[Rank skill compensation]
    N --> Q[Return top opportunities]
    O --> R[Combine demand and salary]
    P --> R
    R --> S[Recommended skill insights]
    Q --> S
```

---

## Project Structure

```text
jobs_analysis/
├── csv_files/
│   ├── company_dim.csv
│   ├── job_postings_fact.csv
│   ├── skills_dim.csv
│   └── skills_job_dim.csv
├── project_sql/
│   ├── top_demanded_skills.sql
│   ├── top_optimal_skills.sql
│   ├── top_paying_jobs.sql
│   ├── top_paying_jobs_skill.sql
│   └── top_paying_skills.sql
├── sql_load/
│   ├── 1_create_database.sql
│   ├── 2_create_tables.sql
│   └── 3_modify_tables.sql
├── cte.sql
├── create.sql
├── subquery.sql
├── subqtwo.sql
├── unions.sql
└── test.sql
```

---

## Setup

### Prerequisites

- PostgreSQL
- pgAdmin or a PostgreSQL-compatible SQL client
- A local copy of this repository

### 1. Create the database

Open [1_create_database.sql](./sql_load/1_create_database.sql) and execute:

```sql
CREATE DATABASE sql_course;
```

### 2. Create tables

Connect to the `sql_course` database, then execute [2_create_tables.sql](./sql_load/2_create_tables.sql).

This creates:

- `company_dim`
- `skills_dim`
- `job_postings_fact`
- `skills_job_dim`
- Foreign keys and indexes

### 3. Load the CSV files

Copy the CSV files into a PostgreSQL-accessible location, such as `C:/PostgresImports/`, then follow [3_modify_tables.sql](./sql_load/3_modify_tables.sql).

Server-side import:

```sql
\copy company_dim FROM 'C:/PostgresImports/company_dim.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
```

Repeat the import pattern for the remaining tables. Use `\copy` in the PSQL Tool if server-side `COPY` reports a permission error.

### 4. Run the analyses

Open any file in [project_sql](./project_sql) and execute it in pgAdmin or PSQL.

```sql
-- Example
SELECT *
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst';
```

---

## Key SQL Concepts

| Concept | Used for |
|---|---|
| `JOIN` | Combining postings, companies and skill dimensions |
| `WHERE` | Filtering roles, location and salary availability |
| `GROUP BY` | Aggregating listings and salaries by skill |
| `COUNT()` | Measuring skill demand |
| `AVG()` | Calculating average skill compensation |
| `ROUND()` | Producing readable salary values |
| CTE / `WITH` | Structuring multi-step demand and salary analysis |
| Subqueries | Filtering and transforming intermediate result sets |
| `CASE` | Categorizing numeric values |
| `UNION ALL` | Combining quarterly result sets |

---

## Skills Demonstrated

- Relational database design
- PostgreSQL table creation and constraints
- CSV data loading
- Foreign-key relationship modeling
- Complex join design
- Common table expressions
- Salary and demand aggregation
- SQL ranking and filtering
- Multi-query analytical workflows

---

## Potential Extensions

- Import results into a BI tool such as Power BI or Tableau
- Build skill-demand visualizations by geography
- Compare remote and on-site salary distributions
- Add posting trend analysis by month and quarter
- Include job title standardization
- Automate the database setup and loading process
- Create a dashboard for recurring analysis

