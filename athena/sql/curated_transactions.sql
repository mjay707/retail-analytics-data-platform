-- Curated transactions (Parquet) in S3 curated layer
CREATE TABLE retail_datalake.curated_transactions
WITH (
  format = 'PARQUET',
  external_location = 's3://jay-retail-analytics-datalake-ca/curated/transactions/',
  write_compression = 'SNAPPY'
) AS
SELECT
  CAST(t.txn_id AS integer) AS txn_id,
  CAST(t.customer_id AS integer) AS customer_id,
  CAST(t.amount AS double) AS amount,
  t.currency,
  date_parse(t.txn_ts, '%Y-%m-%d %H:%i:%s') AS txn_ts
FROM retail_datalake.raw_transactions t
JOIN retail_datalake.curated_customers c
  ON CAST(t.customer_id AS integer) = c.customer_id
WHERE CAST(t.amount AS double) >= 0;
