/*以小时为维度统计咨询用户量*/
INSERT INTO itcast_dws.consult_dws partition (yearinfo, monthinfo, dayinfo)
SELECT
    COUNT(DISTINCT sid),
    COUNT(DISTINCT session_id),
    COUNT(DISTINCT ip),
    hourinfo,
    '1' time_type,
    yearinfo,monthinfo,dayinfo
FROM itcast_dwd.visit_consult_dwd
WHERE msg_count >= 1
GROUP BY yearinfo,monthinfo,dayinfo,hourinfo;
/*以天为维度统计咨询用户量*/
INSERT INTO itcast_dws.consult_dws partition (yearinfo, monthinfo, dayinfo)
SELECT
    COUNT(DISTINCT sid),
    COUNT(DISTINCT session_id),
    COUNT(DISTINCT ip),
    '-1' as hourinfo,
    '2' time_type,
    yearinfo,monthinfo,dayinfo
FROM itcast_dwd.visit_consult_dwd
WHERE msg_count >= 1
GROUP BY yearinfo, monthinfo,dayinfo;
/*以月为维度统计咨询用户量*/
INSERT INTO itcast_dws.consult_dws partition (yearinfo, monthinfo, dayinfo)
SELECT
    COUNT(DISTINCT sid),
    COUNT(DISTINCT session_id),
    COUNT(DISTINCT ip),
    '-1' as hourinfo,
    '3' time_type,
    yearinfo,monthinfo,
    '-1' dayinfo
FROM itcast_dwd.visit_consult_dwd
WHERE msg_count >= 1
GROUP BY yearinfo, monthinfo;
/*以年为维度统计咨询用户量*/
INSERT INTO itcast_dws.consult_dws partition (yearinfo, monthinfo, dayinfo)
SELECT
    COUNT(DISTINCT sid),
    COUNT(DISTINCT session_id),
    COUNT(DISTINCT ip),
    '-1' as hourinfo,
    '4' time_type,
    yearinfo,
    '-1' monthinfo,
    '-1' dayinfo
FROM itcast_dwd.visit_consult_dwd
WHERE msg_count >= 1
GROUP BY yearinfo;