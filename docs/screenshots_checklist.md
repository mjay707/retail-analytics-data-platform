# Screenshots Checklist

Store screenshots under: `docs/screenshots/`

## Capture These (Before Teardown)

### S3
- Bucket overview showing:
  - raw/
  - curated/
  - athena-results/
- Curated paths showing CTAS outputs:
  - curated/customers/
  - curated/transactions/

### Athena
- Database selection set to `retail_datalake`
- Tables list showing raw_* and curated_* tables
- CTAS query run result (Succeeded) for:
  - curated_customers
  - curated_transactions
- Validation query results:
  - counts for curated tables

### Redshift Serverless
- Namespace (`retail-ns`) details showing IAM role attached
- Workgroup (`retail-wg`) status Available
- Query Editor v2:
  - CREATE TABLE executed
  - COPY executed
  - Validation query output (join/aggregation)

### IAM
- Role summary:
  - `RedshiftS3ReadRole`
- Namespace association page confirming role attached

## Notes
- Screenshots are used as proof even if the infrastructure is deleted to control costs.
