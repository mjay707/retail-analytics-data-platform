# Architecture

## Goal
Build an end-to-end retail analytics data platform on AWS that ingests raw data, produces curated analytics-ready datasets, and serves them from a warehouse.

## High-Level Flow
S3 (raw CSV) → Athena (CTAS transforms) → S3 (curated Parquet) → Redshift Serverless → BI/SQL analytics

## Components

### 1) Amazon S3 (Data Lake)
**Purpose:** Durable storage for raw and curated datasets.

**Layout:**
- `raw/customers/` and `raw/transactions/` (source-of-truth CSV)
- `curated/customers/` and `curated/transactions/` (cleaned Parquet)
- `athena-results/` (Athena query outputs)

**Why S3:** Simple, low-cost, scalable lake storage.

---

### 2) Glue Data Catalog (Metadata)
**Purpose:** Stores table schemas and S3 locations used by Athena.
- `retail_datalake.raw_customers`
- `retail_datalake.raw_transactions`
- `retail_datalake.curated_customers`
- `retail_datalake.curated_transactions`

**Note:** ETL via AWS Glue Jobs/Crawlers was blocked on this account, so transformations are done with Athena CTAS while still using the Catalog for metadata.

---

### 3) Amazon Athena (Transform Layer)
**Purpose:** Serverless SQL transformations from raw → curated.
- Cleans and standardizes schema types
- Deduplicates customers by `customer_id` (latest record retained)
- Enforces basic data quality rules
- Enforces referential integrity by joining transactions to curated customers
- Writes analytics-optimized Parquet back to S3 (SNAPPY)

**Why Athena CTAS:** Serverless, low operational overhead, good for batch transforms on S3.

---

### 4) Amazon Redshift Serverless (Warehouse)
**Purpose:** Fast analytics serving layer.
- Loads Parquet curated datasets via `COPY ... FORMAT AS PARQUET`
- Enables low-latency joins/aggregations for BI

**Security:** Uses a dedicated IAM role (`RedshiftS3ReadRole`) attached to the namespace for S3 read access.

---

## Data Quality Rules

### Customers
- `customer_id` must be present
- `full_name` must be present
- email must pass basic sanity check (`LIKE '%@%.%'`)
- dedupe: one row per `customer_id` (keep latest `created_at`)

### Transactions
- `amount >= 0`
- `customer_id` must exist in curated customers (referential integrity)

---

## Operational Characteristics
- Re-runnable: curated layer can be rebuilt safely by clearing curated prefixes and re-running CTAS.
- Cost-aware: Redshift Serverless can be deleted when not in use; Athena costs only per query scanned.

---

## Planned Upgrades
- Incremental loads using a watermark (e.g., max `txn_ts`)
- Partition curated transactions by date in S3 (reduce scan cost)
- Orchestration via Airflow (DAG for Athena → Redshift with retries + monitoring)
- Automated DQ checks with fail-fast behavior
