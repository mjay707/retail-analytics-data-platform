-- Curated customers (Parquet) in S3 curated layer
CREATE TABLE retail_datalake.curated_customers
WITH (
  format = 'PARQUET',
  external_location = 's3://jay-retail-analytics-datalake-ca/curated/customers/',
  write_compression = 'SNAPPY'
) AS
SELECT customer_id, full_name, email, country, created_at
FROM (
  SELECT
    CAST(customer_id AS integer) AS customer_id,
    full_name,
    trim(email) AS email,
    country,
    date_parse(created_at, '%Y-%m-%d') AS created_at,
    row_number() OVER (
      PARTITION BY CAST(customer_id AS integer)
      ORDER BY date_parse(created_at, '%Y-%m-%d') DESC
    ) AS rn
  FROM retail_datalake.raw_customers
  WHERE
    customer_id IS NOT NULL
    AND full_name IS NOT NULL
    AND trim(email) LIKE '%@%.%'
) t
WHERE rn = 1;
