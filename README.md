# Week 3 - Data Talks Zoomcamp

This repository contains solutions for **Week 3** of the Data Talks Zoomcamp, focusing on **BigQuery fundamentals** and data warehouse optimization.

## Contents

- **queries.sql** - SQL solutions demonstrating:
    - External and managed table creation
    - Record counting and data estimation
    - Columnar storage benefits
    - Partitioning and clustering strategies
    - Query optimization techniques

## Key Topics Covered

1. **External Tables** - Reading data directly from GCS buckets without copying
2. **Managed Tables** - Materialized tables for improved query performance
3. **Columnar Databases** - Understanding how BigQuery scans only requested columns
4. **Partitioning** - Organizing data by date to reduce bytes scanned
5. **Clustering** - Organizing data by frequently filtered columns for efficiency
6. **Query Optimization** - Best practices for cost and performance

## Project Structure

```
DE_zoomcamp_week3/
├── queries.sql          # All SQL solutions with comments
├── README.md            # This file
├── .gitignore          # Excludes JSON credential files
└── creds/              # GCP service account credentials
```

## Setup

Ensure your GCP project and dataset credentials are configured in the `creds` folder.
