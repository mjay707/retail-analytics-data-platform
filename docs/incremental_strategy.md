# Incremental Load Strategy (Upgrade Plan)

## Goal
Move from full-refresh CTAS to incremental loads using a watermark.

## Watermark options
- customers: created_at
- transactions: txn_ts

## Approach (Athena + S3)
1. Maintain a small "pipeline_state" table (e.g., in DynamoDB or a small S3 JSON file)
   storing last_successful_txn_ts (watermark).
2. Each run:
   - Read new raw files/records where txn_ts > watermark
   - Write to curated as partitioned Parquet: curated/transactions/txn_date=YYYY-MM-DD/
3. In Redshift:
   - Load only new partitions
   - MERGE/UPSERT into final tables (or load into staging then insert)

## Why this matters
- cheaper (less scan + load)
- faster runs
- safer retries (idempotent)
