CREATE TABLE IF NOT EXISTS customers (
  customer_id INT,
  full_name   VARCHAR(200),
  email       VARCHAR(200),
  country     VARCHAR(10),
  created_at  TIMESTAMP
);

CREATE TABLE IF NOT EXISTS transactions (
  txn_id      INT,
  customer_id INT,
  amount      DOUBLE PRECISION,
  currency    VARCHAR(10),
  txn_ts      TIMESTAMP
);
