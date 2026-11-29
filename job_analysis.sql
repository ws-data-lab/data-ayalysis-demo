
-- 创建数据库
CREATE DATABASE IF NOT EXISTS joboffers;
USE joboffers;

-- ODS原始数据表：存储采集的原始招聘数据
CREATE TABLE ods_job_origin (
    company_name STRING COMMENT '企业名称',
    job_name STRING COMMENT '岗位名称',
    salary STRING COMMENT '薪资',
    area STRING COMMENT '工作城市',
    edu STRING COMMENT '学历',
    work_year STRING COMMENT '工作年限',
    tags ARRAY<STRING> COMMENT '技能标签数组'
)
COMMENT '招聘原始岗位数据表';

-- DWD清洗明细层：清洗过滤脏数据
CREATE TABLE dwd_job_clean (
    company_name STRING,
    job_name STRING,
    salary STRING,
    area STRING,
    edu STRING,
    work_year STRING,
    tags ARRAY<STRING>
)
COMMENT '清洗后岗位明细表';

-- DWS聚合宽表1：城市岗位统计
CREATE TABLE area_aggregated (
    area STRING COMMENT '城市',
    area_count INT COMMENT '岗位数量'
)
COMMENT '各城市岗位统计';

-- DWS聚合宽表2：薪资区间统计
CREATE TABLE salary_aggregated (
    salary_range STRING COMMENT '薪资区间',
    salary_count INT COMMENT '岗位数量'
)
COMMENT '薪资区间岗位统计';

-- DWS聚合宽表3：学历需求统计
CREATE TABLE edu_aggregated (
    edu STRING COMMENT '学历',
    edu_count INT COMMENT '岗位数量'
)
COMMENT '学历要求统计';

-- DWS聚合宽表4：技能标签统计
CREATE TABLE tags_aggregated (
    tag STRING COMMENT '技能名称',
    tag_count INT COMMENT '出现频次'
)
COMMENT '技能标签频次统计';

-- ----------------下面4条就是你实训里的4条业务查询SQL----------------
--1.城市岗位Top10
SELECT area,area_count FROM joboffers.area_aggregated SORT BY area_count DESC LIMIT 10;

--2.薪资区间统计
SELECT salary_range,salary_count FROM joboffers.salary_aggregated SORT BY salary_count DESC;

--3.学历需求统计
SELECT edu,edu_count FROM joboffers.edu_aggregated SORT BY edu_count DESC;

--4.技能标签Top6
SELECT tag,tag_count FROM joboffers.tags_aggregated SORT BY tag_count DESC LIMIT 6;
