/*以小时为维度统计会话页面访问用户量*/
INSERT INTO itcast_dws.visit_dws PARTITION (yearinfo, monthinfo, dayinfo)
SELECT 
    COUNT(DISTINCT sid) sid_total,
    COUNT(DISTINCT session_id) sessionid_total,
    COUNT(DISTINCT ip) ip_total,
    '-1' area,
    '-1' seo_source,
    '-1' origin_channel,
    hourinfo,
    from_url,
    '4' grouptype,
    '1' time_type,
    yearinfo,monthinfo,dayinfo
FROM itcast_dwd.visit_consult_dwd 
GROUP BY from_url,yearinfo,monthinfo,dayinfo,hourinfo;
/*以天为维度统计会话页面访问用户量*/
INSERT INTO itcast_dws.visit_dws PARTITION (yearinfo, monthinfo, dayinfo)
SELECT 
    COUNT(DISTINCT sid) sid_total,
    COUNT(DISTINCT session_id) sessionid_total,
    COUNT(DISTINCT ip) ip_total,
    '-1' area,
    '-1' seo_source,
    '-1' origin_channel,
    '-1' hourinfo,
    from_url,
    '4' grouptype,
    '2' time_type,
    yearinfo,monthinfo,dayinfo
FROM itcast_dwd.visit_consult_dwd 
GROUP BY from_url,yearinfo,monthinfo,dayinfo;
/*以月为维度统计会话页面访问用户量*/
INSERT INTO itcast_dws.visit_dws PARTITION (yearinfo, monthinfo, dayinfo)
SELECT 
    COUNT(DISTINCT sid) sid_total,
    COUNT(DISTINCT session_id) sessionid_total,
    COUNT(DISTINCT ip) ip_total,
    '-1' area,
    '-1' seo_source,
    '-1' origin_channel,
    '-1' hourinfo,
    from_url,
    '4' grouptype,
    '3' time_type,
    yearinfo,monthinfo,
    '-1' dayinfo
FROM itcast_dwd.visit_consult_dwd 
GROUP BY from_url,yearinfo,monthinfo;
/*以年为维度统计会话页面访问用户量*/
INSERT INTO itcast_dws.visit_dws PARTITION (yearinfo, monthinfo, dayinfo)
SELECT 
    COUNT(DISTINCT sid) sid_total,
    COUNT(DISTINCT session_id) sessionid_total,
    COUNT(DISTINCT ip) ip_total,
    '-1' area,
    '-1' seo_source,
    '-1' origin_channel,
    '-1' hourinfo,
    from_url,
    '4' grouptype,
    '4' time_type,
    yearinfo,
    '-1' monthinfo,
    '-1' dayinfo
from itcast_dwd.visit_consult_dwd 
group by from_url,yearinfo;
