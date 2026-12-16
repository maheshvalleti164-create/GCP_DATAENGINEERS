SELECT
  MIN(creation_date) AS first_comment,
  MAX(creation_date) AS last_comment,
  COUNT(*) AS total_rows,
  MIN(id) AS min_id,
  MAX(id) AS max_id
FROM `bigquery-public-data.stackoverflow.comments`;


create schema if not exists demo_dataset;

-- CREATE PARTIOTION TABLE AND NON PARTITION TABLE


CREATE OR REPLACE TABLE demo_dataset.comments_non_partition AS
SELECT * FROM `bigquery-public-data.stackoverflow.comments`;

CREATE OR REPLACE TABLE demo_dataset.comments_partition_month 
partition by TIMESTAMP_TRUNC(creation_date,MONTH)
AS
SELECT * FROM `bigquery-public-data.stackoverflow.comments`;


-- NON PARTITION TABLE SELECT

SELECT ID FROM demo_dataset.comments_non_partition WHERE creation_date='2014-08-01 00:07:35.190000 UTC';


-- PARTIITON TABLE SELECT

SELECT ID FROM demo_dataset.comments_partition_month WHERE creation_date='2014-08-01 00:07:35.190000 UTC';


-- 1 Only one partitioning column per table.

CREATE OR REPLACE TABLE demo_dataset.comments_partition_month 
partition by TIMESTAMP_TRUNC(creation_date,MONTH)
AS
SELECT * FROM `bigquery-public-data.stackoverflow.comments`;


--2 The column must be DATE, TIMESTAMP, DATETIME or INTEGER. Strings and floats are not allowed

CREATE OR REPLACE TABLE demo_dataset.comments_partition_month 
partition by 	user_display_name
AS
SELECT * FROM `bigquery-public-data.stackoverflow.comments`;


--3 Maximum of 10,000 partitions per table

SELECT COUNT(*) AS PARTITION_COUNT
FROM demo_dataset.INFORMATION_SCHEMA.PARTITIONS
WHERE TABLE_NAME='comments_partition_month';

SELECT 10000/12;

select 10000/365;


--4 A single job can modify at most 4,000 partitions

-- Daily

CREATE OR REPLACE TABLE demo_dataset.comments_partition_DAY 
partition by TIMESTAMP_TRUNC(creation_date,DAY)
AS
SELECT * FROM `bigquery-public-data.stackoverflow.comments`;


-- error: Too many partitions produced by query, allowed 4000, query produces at least 5169 partitions 

-- will change the condition from day to month

-- Monthly

CREATE OR REPLACE TABLE demo_dataset.comments_partition_DAY 
partition by TIMESTAMP_TRUNC(creation_date,MONTH)
AS
SELECT * FROM `bigquery-public-data.stackoverflow.comments`;



--5  The partitioning specification cannot be changed after creation. The table must be recreated.

ALTER TABLE `fast-sign-517608-d7.demo_dataset.comments_partition_month`
PARTITION BY DATE(creation_date)

-- error : Unexpected keyword PARTITION at [2:1]

-- by using alter table we can chnage option and add,drop,rename column as we seen in sql.


--7. Rows with NULL or out-of-range values go to the special __NULL__ or __UNPARTITIONED__ partitions.


select min(id) as min_id,
max(id) as max_id
from bigquery-public-data.stackoverflow.comments;

CREATE OR REPLACE TABLE demo_dataset.comments_id_range
PARTITION BY RANGE_BUCKET(id, GENERATE_ARRAY(0, 100000000, 5000000)) AS
SELECT * FROM `bigquery-public-data.stackoverflow.comments`;

-- lets check  __NULL__ or __UNPARTITIONED__

SELECT COUNT(*) AS partition_count
FROM demo_dataset.INFORMATION_SCHEMA.PARTITIONS
WHERE table_name = 'comments_id_range'
AND partition_id  IN ('__NULL__', '__UNPARTITIONED__');


--8. The partition column cannot be a repeated (ARRAY) field or a field nested inside a STRUCT.


CREATE OR REPLACE TABLE demo_dataset.orders (
order_id INT64,
tags ARRAY<STRING>
);

CREATE TABLE demo_dataset.orders_partitioned
PARTITION BY tags
AS
SELECT * FROM demo_dataset.orders;


--9. Filters that depend on non-constant expressions, such as some subqueries, may not prune partitions at planning time.


SELECT creation_date
FROM `fast-sign-517608-d7.demo_dataset.comments_partition_month`
WHERE creation_date >= '2016-01-01'
AND creation_date < '2016-02-01';


-- Subquery
SELECT creation_date
FROM `fast-sign-517608-d7.demo_dataset.comments_partition_month`
WHERE creation_date = (select creation_date from `fast-sign-517608-d7.demo_dataset.comments_partition_month`
where creation_date>='2016-01-01' AND creation_date < '2016-02-01');
