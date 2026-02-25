#!/bin/bash

BUCKET="jay-retail-analytics-datalake-ca"

echo "Cleaning curated S3 folders..."

aws s3 rm s3://$BUCKET/curated/customers/ --recursive
aws s3 rm s3://$BUCKET/curated/transactions/ --recursive

echo ""
echo "Now run the following in Athena (in order):"
echo "1. DROP TABLE retail_datalake.curated_transactions;"
echo "2. DROP TABLE retail_datalake.curated_customers;"
echo "3. Run athena/sql/curated_customers.sql"
echo "4. Run athena/sql/curated_transactions.sql"

echo ""
echo "Then in Redshift Query Editor:"
echo "1. Run redshift/sql/create_tables.sql"
echo "2. Run redshift/sql/load_from_s3.sql"

echo ""
echo "Pipeline reset complete."
