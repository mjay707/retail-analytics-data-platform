# Retail Analytics Data Platform (AWS)

## Architecture
S3 (raw CSV) → Athena CTAS (curated Parquet) → Redshift Serverless (warehouse) → Analytics queries

## Data Lake Layout (S3)
- raw/customers/
- raw/transactions/
- curated/customers/ (Parquet)
- curated/transactions/ (Parquet)
- athena-results/

## How to Run (V1)
1. Upload raw CSVs to S3 under `raw/`
2. In Athena, run:
   - `athena/sql/curated_customers.sql`
   - `athena/sql/curated_transactions.sql`
3. In Redshift Query Editor, run:
   - `redshift/sql/create_tables.sql`
   - `redshift/sql/load_from_s3.sql`

## Data Quality Rules
- customers: keep rows with non-null customer_id + full_name and basic email check
- customers: dedupe by customer_id (latest created_at wins)
- transactions: amount >= 0
- transactions: customer_id must exist in curated_customers

## Notes
- Glue ETL/Crawlers were blocked on this account; Athena CTAS was used for serverless transformation.
