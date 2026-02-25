# Operational Guidelines

## Architecture Overview

This project implements a layered data platform on AWS:

S3 (raw CSV) → Athena (CTAS transformation) → S3 (curated Parquet) → Redshift Serverless → Analytics queries

The system separates:
- Raw ingestion layer
- Curated transformation layer
- Warehouse serving layer

---

## Design Decisions

### Layered Data Lake
- `raw/` stores original CSV files.
- `curated/` stores cleaned, deduplicated Parquet files.
- Raw data is never modified.

### Parquet + SNAPPY
- Columnar format improves analytics performance.
- SNAPPY compression balances performance and cost.

### Data Quality Enforcement
- Customers:
  - Non-null customer_id
  - Non-null full_name
  - Basic email sanity check
  - Deduplication using window function (latest record retained)
- Transactions:
  - amount >= 0
  - customer_id must exist in curated_customers

### Referential Integrity
Transactions are joined against curated_customers before loading to the warehouse.

### IAM and Security
- Explicit IAM roles created for Redshift to access S3.
- No root credentials used.
- Principle of least privilege applied.

---

## Incremental Load Strategy (Planned Upgrade)

To evolve from full refresh to incremental loads:

1. Maintain a watermark (e.g., max txn_ts).
2. Partition curated layer by date (e.g., txn_date=YYYY-MM-DD).
3. Load only new partitions into Redshift.
4. Use staging tables + MERGE for idempotent updates.

---

## Cost Management

- Redshift Serverless can be deleted when not in use.
- Athena incurs cost only per query scanned.
- S3 lifecycle rules can be added for archival.
- IAM roles are minimal and service-scoped.

---

## Teardown Procedure

To avoid ongoing cost:

1. Delete Redshift Serverless workgroup and namespace.
2. Optionally remove curated S3 data.
3. Remove unused IAM roles.

Raw data can be retained for reproducibility.
