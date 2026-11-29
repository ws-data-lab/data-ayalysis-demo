--创建数据库joboffers
CREATE DATABASE joboffers;

--创建表area_aggregated
CREATE TABLE joboffers.area_aggregated (
  area VARCHAR(50),
  area_count INT
);

--创建表tags_aggregated
CREATE TABLE joboffers.tags_aggregated (
  tag VARCHAR(50),
  tag_count INT
);

--创建表salary_aggregated
CREATE TABLE joboffers.salary_aggregated (
  salary_range VARCHAR(50),
  salary_count INT
);

--创建表salary_aggregated
CREATE TABLE joboffers.edu_aggregated (
  edu VARCHAR(50),
  edu_count INT
)
