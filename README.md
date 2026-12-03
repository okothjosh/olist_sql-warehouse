# Olist SQL Warehouse

## Project brief

### Purpose
Build a SQL data warehouse from the Olist e-commerce dataset so that its order, customer, product, seller, payment, delivery, and review data can be analyzed consistently. The project is intended to demonstrate core data warehousing practices, including raw data loading, data quality checks, dimensional modeling, analysis, and basic performance tuning.

### Intended users
This is a student learning project for practicing SQL and data warehouse design. Its outputs are intended for students and analysts exploring the Olist dataset, rather than for operational or production decision-making.

### Questions this project aims to answer
- How do order volumes and sales change over time?
- Which product categories contribute the most to sales, and how do they vary over time?
- How long does delivery take, and how often do orders arrive later than the estimated delivery date?
- How are review scores associated with delivery performance?
- Which sellers and geographic areas have the highest order activity?

### Scope
The initial version focuses on the publicly available Olist Brazilian e-commerce dataset and the SQL workflow for loading, validating, modeling, and analyzing its CSV tables. It will cover the tables available in the chosen dataset release, with analysis centered on orders, order items, customers, products, sellers, payments, delivery, and reviews. The exact dataset release, table list, date coverage, and any exclusions will be recorded after the source files have been obtained and inspected.

### Initial assumptions and boundaries
- Raw CSV data will be stored locally in `data/` and excluded from version control.
- The raw layer should preserve source values; cleaning and type conversions belong in later stages.
- Analytical definitions (such as what counts as sales, how cancelled orders are treated, and how delivery time is calculated) must be documented alongside the relevant queries.
- This project is educational. Findings depend on the dataset release and documented assumptions and should not be treated as operational business reporting.

## Database and dataset

This project uses **MySQL Server 8.0 or later**. The initial setup script creates a database named `olist_warehouse`. In MySQL, databases serve as namespaces; tables will use prefixes such as `raw_`, `stg_`, `dim_`, and `fact_` to distinguish warehouse layers.

Download the **Brazilian E-Commerce Public Dataset by Olist** from [Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), extract the CSV files into the local `data/` directory, and record the dataset release and download date in [`docs/dataset-notes.md`](docs/dataset-notes.md). Do not commit the CSVs; `data/` is ignored by Git.

## Getting started

1. Install and start MySQL Server 8.0+ and open a MySQL client (for example, MySQL Workbench or the `mysql` command-line client).
2. Download and extract the Olist CSV dataset into `data/`.
3. Record the source/release and inspect the files using the checklist in `docs/dataset-notes.md`.
4. Run `sql/00_setup.sql` to create the database.
5. Continue with the remaining SQL scripts in order. The raw table definitions and import commands will be written after the CSV headers and local import method have been verified.

For the command-line client, from the repository root run:

```bash
mysql -u YOUR_MYSQL_USER -p < sql/00_setup.sql
```

Replace `YOUR_MYSQL_USER` with your MySQL username. The script creates the database if needed and does not drop existing databases or tables.

## Project workflow
The SQL scripts are intended to be run in sequence:

1. `sql/00_setup.sql` — prepare the database.
2. `sql/01_load_raw.sql` — create and load raw tables.
3. `sql/02_quality_checks.sql` — inspect completeness, duplicates, valid values, and relationships.
4. `sql/03_dimensions.sql` — build descriptive dimensions.
5. `sql/04_facts.sql` — build analytical fact tables.
6. `sql/05_analysis.sql` — answer the project questions.
7. `sql/06_performance.sql` — review query performance and add justified optimizations.

The CSV files have not yet been inspected, so table definitions, exact file names, row counts, date coverage, import configuration, and data-quality findings remain to be filled in after the dataset is downloaded locally.
