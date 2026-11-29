--创建数据库joboffers
CREATE DATABASE IF NOT EXISTS joboffers;

--创建表job_ods
CREATE EXTERNAL TABLE joboffers.job_ods (
  job_title STRING
)
PARTITIONED BY (dt STRING)
LOCATION '/job/ods/job_ods';

--创建表job_dwd
CREATE TABLE joboffers.job_dwd (
  job_area STRING,
  job_tags ARRAY<STRING>,
  job_salary_min INT,
  job_salary_max INT,
  job_edu STRING
)
PARTITIONED BY (dt STRING)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
COLLECTION ITEMS TERMINATED BY ';';

--创建表job_dwm
CREATE TABLE joboffers.job_dwm (
  job_area STRING,
  job_tags ARRAY<STRING>,
  job_salary_min INT,
  job_salary_max INT,
  job_edu STRING,
  salary_range STRING
)
PARTITIONED BY (dt STRING)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',';

--创建表area_aggregated
CREATE TABLE joboffers.area_aggregated (
  area STRING,
  area_count INT
)
PARTITIONED BY (dt STRING)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',';

--创建表tags_aggregated
CREATE TABLE joboffers.tags_aggregated (
  tag STRING,
  tag_count INT
)
PARTITIONED BY (dt STRING)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',';

--创建表salary_aggregated
CREATE TABLE joboffers.salary_aggregated (
  salary_range STRING,
  salary_count INT
)
PARTITIONED BY (dt STRING)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',';

--创建表edu_aggregated
CREATE TABLE joboffers.edu_aggregated (
  edu STRING,
  edu_count INT
)
PARTITIONED BY (dt STRING)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',';

--向表job_ods加载数据
LOAD DATA INPATH '/job/origin/2023-12-08' INTO TABLE joboffers.job_ods PARTITION (dt = '2023-12-08');

--向表job_dwd加载数据
LOAD DATA INPATH '/job/output/2023-12-08/part-r-00000' INTO TABLE joboffers.job_dwd PARTITION (dt = '2023-12-08');

--向表job_dwd加载数据
INSERT OVERWRITE TABLE joboffers.job_dwm
PARTITION (dt='2023-12-08')
SELECT 
  job_area,job_tags,job_salary_min,job_salary_max,job_edu,
  CASE 
    WHEN median < 5000 THEN '(0，5000)' 
     WHEN median >= 5000 AND median < 10000 THEN '[5000，10000)' 
     WHEN median >= 10000 AND median < 15000 THEN '[10000，15000)' 
     WHEN median >= 15000 AND median < 20000 THEN '[15000，20000)' 
     WHEN median >= 20000 AND median < 25000 THEN '[20000，25000)' 
     WHEN median >= 25000 AND median < 30000 THEN '[25000，30000)'
     WHEN median >= 30000 AND median < 35000 THEN '[30000，35000)'
     WHEN median >= 35000 AND median < 40000 THEN '[35000，40000)' 
    ELSE '[40000，+∞)' 
  END AS salary_range
FROM (
  SELECT 
    job_area,job_tags,job_salary_min,job_salary_max,job_edu,
    (job_salary_min + job_salary_max) / 2 AS median 
  FROM 
    joboffers.job_dwd
)subquery;