/*以小时为维度根据来源渠道统计访问用户量*/
INSERT INTO itcast_dws.visit_dws PARTITION (yearinfo, monthinfo, dayinfo)
SELECT
    COUNT(DISTINCT sid) sid_total,
    COUNT(DISTINCT session_id) session_total,
    COUNT(DISTINCT ip) ip_total,
    '-1' area,
    '-1' seo_source,
    origin_channel,
    hourinfo,
    '-1' from_url,
    '3' grouptype,
    '4' time_type,
    yearinfo, monthinfo, dayinfo
FROM itcast_dwd.visit_consult_dwd
GROUP BY origin_channelyearinfo, monthinfo, dayinfo,hourinfo;

/*以天为维度根据来源渠道统计访问用户量*/
INSERT INTO itcast_dws.visit_dws PARTITION (yearinfo, monthinfo, dayinfo)
SELECT
    COUNT(DISTINCT sid) sid_total,
    COUNT(DISTINCT session_id) session_total,
    COUNT(DISTINCT ip) ip_total,
    '-1' area,
    '-1' seo_source,
    origin_channel,
    '-1' hourinfo,
    '-1' from_url,
    '3' grouptype,
    '4' time_type,
    yearinfo, monthinfo, dayinfo
FROM itcast_dwd.visit_consult_dwd
GROUP BY origin_channelyearinfo, monthinfo, dayinfo;

/*以月为维度根据来源渠道统计访问用户量*/
INSERT INTO itcast_dws.visit_dws PARTITION (yearinfo, monthinfo, dayinfo)
SELECT
    COUNT(DISTINCT sid) sid_total,
    COUNT(DISTINCT session_id) session_total,
    COUNT(DISTINCT ip) ip_total,
    '-1' area,
    '-1' seo_source,
    origin_channel,
    '-1' hourinfo,
    '-1' from_url,
    '3' grouptype,
    '4' time_type,
    yearinfo, monthinfo, 
    '-1' dayinfo
FROM itcast_dwd.visit_consult_dwd
GROUP BY origin_channel,yearinfo, monthinfo;

/*以年为维度根据来源渠道统计访问用户量*/
INSERT INTO itcast_dws.visit_dws PARTITION (yearinfo, monthinfo, dayinfo)
SELECT
    COUNT(DISTINCT sid) sid_total,
    COUNT(DISTINCT session_id) session_total,
    COUNT(DISTINCT ip) ip_total,
    '-1' area,
    '-1' seo_source,
    origin_channel,
    '-1' hourinfo,
    '-1' from_url,
    '3' grouptype,
    '4' time_type,
    yearinfo, 
    '-1' monthinfo, 
    '-1' dayinfo
FROM itcast_dwd.visit_consult_dwd
GROUP BY origin_channel, yearinfo;