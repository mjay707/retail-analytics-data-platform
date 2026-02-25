BUCKET=jay-retail-analytics-datalake-ca
ROLE_ARN=arn:aws:iam::697706169273:role/RedshiftS3ReadRole

.PHONY: help clean-curated show-s3 runbook

help:
	@echo "Targets:"
	@echo "  make clean-curated   - delete curated S3 outputs (customers + transactions)"
	@echo "  make show-s3         - list curated outputs in S3"
	@echo "  make runbook         - print run instructions for Athena + Redshift"

clean-curated:
	aws s3 rm s3://$(BUCKET)/curated/customers/ --recursive
	aws s3 rm s3://$(BUCKET)/curated/transactions/ --recursive

show-s3:
	aws s3 ls s3://$(BUCKET)/curated/ --recursive

runbook:
	@echo "ATHENA (run in order):"
	@echo "  1) USE retail_datalake;"
	@echo "  2) DROP TABLE IF EXISTS retail_datalake.curated_transactions;"
	@echo "  3) DROP TABLE IF EXISTS retail_datalake.curated_customers;"
	@echo "  4) Run athena/sql/curated_customers.sql"
	@echo "  5) Run athena/sql/curated_transactions.sql"
	@echo ""
	@echo "REDSHIFT:"
	@echo "  1) Run redshift/sql/create_tables.sql"
	@echo "  2) Run redshift/sql/load_from_s3.sql (uses IAM role: $(ROLE_ARN))"
