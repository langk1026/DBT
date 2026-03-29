# dbt Payment Analytics

A private dbt project for transforming payment infrastructure data. It supports using either AWS Athena or Google BigQuery as the query engine, serving as the foundation for the core payment analytics data models.

## Project Structure

This project has been streamlined and currently contains two main models:

1. **Transaction Table** (`models/transaction.sql`)
   - `tranID`: Unique identifier for the transaction
   - `merchantID`: Reference to the merchant profile
   - `channel`: The processing channel for the transaction
   - `currency`: The transaction currency
   - `integration_type`: Type of integration used for processing
   - `bill_amt`: Total billed amount
   - `channel_cost`: Expenses associated with the processing channel
   - `gross_profit`: Profit attained after deducting channel cost

2. **Profile Table** (`models/profile.sql`)
   - `merchantID`: Unique identifier for a merchant
   - `company`: Name of the company
   - `agent`: Authorized agent
   - `terminalID`: Associated terminal identifier

## Stack

| Layer | Technology |
|---|---|
| Source (OLTP) | MySQL / SingleStore |
| Raw Storage | AWS S3 (Parquet, partitioned) |
| Catalog | AWS Glue Data Catalog / BigQuery Datasets |
| Query Engine | AWS Athena or Google BigQuery |
| Transformation | dbt Core 1.8+ |

## Setup Instructions

### 1. Install dependencies

```bash
pip install -r requirements.txt
dbt deps
```

### 2. Configure Cloud Credentials

**For AWS Athena (Primary/Existing):**
Configure your AWS defaults or set the environment variables:
```bash
aws configure --profile default
```
Alternatively:
```bash
export AWS_ACCESS_KEY_ID=your_access_key
export AWS_SECRET_ACCESS_KEY=your_secret_key
export AWS_DEFAULT_REGION=ap-southeast-1
```

**For Google BigQuery (Alternative):**
Set up your Google Cloud service account key:
```bash
export GOOGLE_APPLICATION_CREDENTIALS="/path/to/your/service-account.json"
```

### 3. Configure Profiles

Copy the provided `profiles.yml` to your user directory `~/.dbt/profiles.yml`. Depending on your chosen data warehouse, configure the target parameters:

**If targeting Athena:**
- Ensure type is set to `athena`
- `s3_staging_dir` for your Athena query results bucket
- `s3_data_dir` for your dbt output bucket
- `database` for your Glue catalog database name

**If targeting BigQuery:**
- Ensure type is set to `bigquery`
- `method` set to `oauth` or `service-account`
- `project` for your GCP project ID
- `dataset` for your target BigQuery dataset name

Note: `profiles.yml` should not be committed if it contains sensitive credentials.

### 4. Running the Project

```bash
# Verify the database connection
dbt debug

# Build the models
dbt build

# Run the test suites
dbt test
```
