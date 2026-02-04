-- Creating external table

CREATE OR REPLACE EXTERNAL TABLE `your_project.your_dataset.external_yellow_tripdata_first_semester`
OPTIONS (
  format = 'PARQUET',
  uris = ['gs://your_bucket_path']
);

-- Creating managed table from external table
CREATE OR REPLACE TABLE `your_project.your_dataset.yellow_tripdata_first_semester_non_partitioned` AS
SELECT * FROM `your_project.your_dataset.external_yellow_tripdata_first_semester`;


-- Question 1. Counting records

SELECT 
    COUNT(vendor_id) AS records
FROM `your_project.your_dataset.yellow_tripdata_first_semester_non_partitioned`;

 --> 20332093

 -- Question 2. Data read estimation

SELECT
  COUNT(DISTINCT pu_location_id) AS qntd_locations
FROM `your_project.your_dataset.yellow_tripdata_first_semester_non_partitioned`;

SELECT
  COUNT(DISTINCT pu_location_id) AS qntd_locations
FROM `your_project.your_dataset.external_yellow_tripdata_first_semester`;

--> 0 MB for the External Table and 155.12 MB for the Materialized Table

-- Question 3. Understanding columnar storage

SELECT
  pu_location_id
FROM `your_project.your_dataset.yellow_tripdata_first_semester_non_partitioned`;

SELECT
  pu_location_id,
  do_location_id
FROM `your_project.your_dataset.yellow_tripdata_first_semester_non_partitioned`;

--> BigQuery is a columnar database, and it only scans the specific columns requested in the query. 
-- Querying two columns (PULocationID, DOLocationID) requires reading more data than querying one 
-- column (PULocationID), leading to a higher estimated number of bytes processed.

-- Question 4. Counting zero fare trips

SELECT
  COUNT(fare_amount) AS no_fare_amount
FROM `your_project.your_dataset.yellow_tripdata_first_semester_non_partitioned`
WHERE fare_amount = 0;

--> 8,333

-- Question 5. Partitioning and clustering

-- What is the best strategy to make an optimized table in Big Query if your query 
-- will always filter based on tpep_dropoff_datetime and order the results by VendorID (Create a new table with this strategy)?

CREATE TABLE `your_project.your_dataset.yellow_tripdata_first_semester_partitioned_clustered`
PARTITION BY 
  DATE(tpep_dropoff_datetime)
CLUSTER BY
  vendor_id
AS
  SELECT * FROM `your_project.your_dataset.yellow_tripdata_first_semester_non_partitioned`;

--> Partition by tpep_dropoff_datetime and Cluster on VendorID

-- Question 6. Partition benefits

SELECT 
  DISTINCT vendor_id
FROM `your_project.your_dataset.yellow_tripdata_first_semester_partitioned_clustered`
WHERE DATE(tpep_dropoff_datetime) BETWEEN "2024-03-01" AND "2024-03-15";

SELECT 
  DISTINCT vendor_id
FROM `your_project.your_dataset.yellow_tripdata_first_semester_non_partitioned`
WHERE DATE(tpep_dropoff_datetime) BETWEEN "2024-03-01" AND "2024-03-15";

--> 310.24 MB for non-partitioned table and 26.84 MB for the partitioned table

-- Question 7. External table storage

-- Where is the data stored in the External Table you created?

--> GCP Bucket

-- Question 8. Clustering best practices

-- It is best practice in Big Query to always cluster your data

--> False

-- Question 9. Understanding table scans

-- Write a SELECT count(*) query FROM the materialized table you created. How many bytes does it estimate will be read? Why?
--> Estimates 0 bytes. Because BigQuery uses a metadata-only operation to retrieve the row count for the table,
-- so it does not need to scan the actual data.