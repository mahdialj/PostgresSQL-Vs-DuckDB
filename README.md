# CIS422 Final Project: PostgreSQL vs. DuckDB on the Citi Bike System Data

## Team Members

Our group has two members: Mahdi Aljaberi and Joshua Nobles. We worked together on the project. We both contributed to all areas of the project, but Mahdi focused on the documentation and diagrams, and Joshua focused on the code and execution.

## Dataset

The dataset we used is the [New York Citi Bike System Data](https://citibikenyc.com/system-data). This data is provided according to the [NYCBS Data Use Policy](https://www.citibikenyc.com/data-sharing-policy). The dataset includes trip information for Citi Bike trips across New York from the past 13 years, including ride type and ID, ride start and end times, start and end locations (stations and latitude-longitude coordinates), and whether the rider has a membership. This dataset is large enough to test the effectiveness of different database systems.

The dataset provides several years of data, and we focused on the 2018 data for this project. The dataset changes format in the more recent years, and the older data provides more information for more interesting queries. After cleaning, the 2018 data contains 18,853,385 trips, 850 stations, and one row for each bicycle.

For size reasons, the raw and transformed datasets are not included in this repository (the `data/` folder is in `.gitignore`). The dataset used can be downloaded here: https://s3.amazonaws.com/tripdata/index.html at the `2018-citibike-tripdata.zip` link.

## Database Systems

The database system we used is PostgreSQL because it is open-source, uses SQL for data management, is ACID-compliant, and effective in managing large amounts of data. PostgreSQL is widely regarded as a standard for enterprise-level tasks and for complex data analysis and served as a baseline to compare with our second database system.

For our second database system, we used DuckDB, a relational (table-oriented) DBMS that supports SQL, to see how its focus on analytical queries compares to PostgreSQL. We chose to use DuckDB as it is open-source under the MIT license, has no external dependencies, and supports direct querying of CSV files, which our dataset consists of. DuckDB is designed to support analytical query workloads, which are characterized by complex, relatively long-running queries that process significant portions of the stored dataset; for example, aggregations over entire tables or joins between several large tables.

## Project Rationale

We chose this dataset and database system for our project because it is a large dataset, with many potential queries to explore the dataset. This allowed us to compare the two database systems that we used effectively. We hope to demonstrate our understanding of massive data management and of the content covered in this course, demonstrating our understanding of SQL and the sections of the syllabus on query execution and optimization.

## Repository Contents

| File | Description |
|---|---|
| `dataclean.ipynb` | Data cleaning notebook: reads the raw csv files in `data/raw` and writes `stations.csv`, `bicycles.csv`, and `trips.csv` to `data/transformed` |
| `ddl.sql` | DDL statements that create the `stations`, `bicycles`, and `trips` tables (same file for PostgreSQL and DuckDB) |
| `dml.sql` | DML statements that load the transformed csv files in DuckDB |
| `dml_postgres.sql` | DML statements that load the transformed csv files in PostgreSQL with `\copy`, then collect table statistics |
| `ddl_indexes.sql` | Index on `trips(bike_id)` used to test Q3 after indexing |
| `queries.sql` | The four queries (Q1 to Q4), used to check that the output is correct and consistent across both systems |
| `benchmarkqueries.sql` | The four queries with `EXPLAIN ANALYZE`, the index, and Q3 after indexing |
| `graphs.ipynb` | Python notebook that summarizes the execution times and produces the graphs (it can also collect the times again) |
| `results/benchmark_times.csv` | Execution time of each run of each query in each system |
| `results/execution_times.png`, `results/indexing_q3.png` | Graphs produced by `graphs.ipynb` |
| `paper/main.tex` | LaTeX source of the final report |

## Queries

- **Q1:** whether duration of trips is related to gender, number of trips by each gender (unknown gender is excluded).
- **Q2:** whether average duration of trip is related to subscriber status, with total number of trips by each subscriber status.
- **Q3:** the statistics for a specific bicycle (bike 16612). Q3 was designed to test the benefits of indexing in both database systems.
- **Q4:** the 20 most popular routes between two stations, where a trip from A to B and a trip from B to A count as the same route. Q4 is a more complicated query designed to test the performance of both systems on larger analytical queries.

## Instructions for Reproducing the Experiments

All commands are run from the root of the repository, so the relative paths in the SQL files resolve.

### 1. Download and transform the dataset

1. Download `2018-citibike-tripdata.zip` from https://s3.amazonaws.com/tripdata/index.html.
2. Extract the monthly csv files directly into `data/raw/` (the notebook reads `data/raw/*.csv`, so move the files out of any subfolders).
3. Install the Python packages: `pip install pandas matplotlib jupyter duckdb "psycopg[binary]"`.
4. Run every cell of `dataclean.ipynb`. It writes `data/transformed/stations.csv`, `data/transformed/bicycles.csv`, and `data/transformed/trips.csv`.

### 2. PostgreSQL

```bash
createdb cis422proj
psql -d cis422proj -f ddl.sql
psql -d cis422proj -f dml_postgres.sql
```

`dml_postgres.sql` uses the psql `\copy` command instead of `COPY`, since the PostgreSQL server may not have permission to read files in a user folder. `\copy` reads the files on the client side. The queries can then be run in pgAdmin 4 or psql:

```bash
psql -d cis422proj -f queries.sql             # query outputs
psql -d cis422proj -f benchmarkqueries.sql    # EXPLAIN ANALYZE, then index, then Q3 indexed
```

To run the benchmark again from the beginning, drop the index first with `DROP INDEX IF EXISTS idx_bike_id;`.

### 3. DuckDB

Using the DuckDB command line client (we used DBeaver, which runs the same SQL):

```bash
duckdb cis422projdbduck.duckdb < ddl.sql
duckdb cis422projdbduck.duckdb < dml.sql
duckdb cis422projdbduck.duckdb < queries.sql
duckdb cis422projdbduck.duckdb < benchmarkqueries.sql
```

### 4. Benchmarks and graphs

1. Run each query in `benchmarkqueries.sql` 5 times in each system, before indexing for Q1 to Q4, and after creating `idx_bike_id` for Q3 (indexed). Record the `Execution Time` from PostgreSQL and the `Total Time` from DuckDB (converted to ms) in `results/benchmark_times.csv`.
2. Alternatively, set `RUN_BENCHMARKS = True` in the second cell of `graphs.ipynb` (and edit `PG_CONNINFO` and `DUCKDB_FILE` if needed). The notebook then runs every query 5 times in both systems and writes `results/benchmark_times.csv` itself.
3. Run `graphs.ipynb` to print the average times and produce `results/execution_times.png` and `results/indexing_q3.png`.

## Report

The final report is written as an academic research paper in LaTeX (Overleaf), and it documents the dataset, the data transformation, the ER diagram, the schema, the methodology, the benchmarks, and our conclusions.
