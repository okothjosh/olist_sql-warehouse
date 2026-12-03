# Dataset notes and inspection checklist

## Source
- Dataset: Brazilian E-Commerce Public Dataset by Olist
- Source: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce
- Release/version: **Fill in after download**
- Download date: **Fill in after download**
- Local location: `data/` (excluded from Git)

## File inventory
After extracting the download into `data/`, record each CSV filename and its row count here. Do not commit the raw files.

| CSV file | Rows (excluding header) | Notes |
| --- | ---: | --- |
| _Fill in after download_ | | |

## Inspection checklist
For every CSV, record:

- Column names and observed values/types
- Row count and duplicate rows
- Null/blank counts by column
- Candidate primary key and duplicate key count
- Candidate foreign-key relationships and unmatched values
- Date range for date/time columns
- Numeric ranges and any invalid or surprising values

Do not infer production table schemas solely from filenames. Verify the actual headers and sample records first, then document decisions before implementing `sql/01_load_raw.sql`.

## Import environment
- MySQL Server version: **Fill in**
- Client/import method: **Fill in** (for example, MySQL Workbench import wizard or `LOAD DATA LOCAL INFILE`)
- Any relevant local import settings: **Fill in**

Never put credentials, private paths, or raw CSV contents in this tracked file.
