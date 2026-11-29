--分析大数据职位的区域分布
INSERT OVERWRITE TABLE joboffers.area_aggregated 
PARTITION (dt='2023-12-08') 
SELECT job_area,COUNT(1) FROM joboffers.job_dwd GROUP BY job_area;

--分析大数据职位的薪资区间
INSERT OVERWRITE TABLE joboffers.salary_aggregated 
PARTITION (dt='2023-12-08') 
SELECT salary_range, COUNT(*)
FROM joboffers.job_dwm 
GROUP BY salary_range;

--分析大数据职位的学历要求
INSERT OVERWRITE TABLE joboffers.edu_aggregated 
PARTITION (dt='2023-12-08') 
SELECT job_edu, COUNT(*) 
FROM joboffers.job_dwd 
GROUP BY job_edu;

--分析大数据职位的职位标签
INSERT OVERWRITE TABLE joboffers.tags_aggregated 
PARTITION (dt='2023-12-08') 
SELECT tag, COUNT(*) 
FROM joboffers.job_dwd
LATERAL VIEW explode(job_tags) exploded_tags AS tag
GROUP BY tag;
