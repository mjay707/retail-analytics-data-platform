-- Replace arn:aws:iam::697706169273:role/RedshiftS3ReadRole below with your IAM role:
-- arn:aws:iam::<account-id>:role/RedshiftS3ReadRole

TRUNCATE TABLE customers;

COPY customers
FROM 's3://jay-retail-analytics-datalake-ca/curated/customers/'
IAM_ROLE 'arn:aws:iam::697706169273:role/RedshiftS3ReadRole'
FORMAT AS PARQUET;

TRUNCATE TABLE transactions;

COPY transactions
FROM 's3://jay-retail-analytics-datalake-ca/curated/transactions/'
IAM_ROLE 'arn:aws:iam::697706169273:role/RedshiftS3ReadRole'
FORMAT AS PARQUET;
