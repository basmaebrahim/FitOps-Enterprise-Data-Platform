CREATE OR REPLACE VIEW vw_IncidentDashboard AS
SELECT 
    i.incident_id,
    i.title,
    i.issue_type,
    i.severity,
    i.status,
    i.reported_at,
    i.resolved_at,
    DATEDIFF(i.resolved_at, i.reported_at) AS resolution_days,
    u.first_name,
    u.last_name,
    u.email AS user_email,
    d.device_type,
    d.app_version,
    i.assigned_to
FROM incidents i
JOIN users u ON i.user_id = u.user_id
LEFT JOIN devices d ON i.device_id = d.device_id;
select * from vw_IncidentDashboard 
where status not in ("Resloved" , "Closed") 
AND reported_at < DATE_SUB(NOW(), INTERVAL 3 DAY);