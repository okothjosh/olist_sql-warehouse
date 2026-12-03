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

## Project workflow
The SQL scripts are intended to be run in sequence:

1. `sql/00_setup.sql` — prepare database schemas and settings.
2. `sql/01_load_raw.sql` — create and load raw tables.
3. `sql/02_quality_checks.sql` — inspect completeness, duplicates, valid values, and relationships.
4. `sql/03_dimensions.sql` — build descriptive dimensions.
5. `sql/04_facts.sql` — build analytical fact tables.
6. `sql/05_analysis.sql` — answer the project questions.
7. `sql/06_performance.sql` — review query performance and add justified optimizations.

The database engine, setup instructions, dataset source, and detailed run commands will be documented once confirmed for the project environment.
