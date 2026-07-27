CREATE OR REPLACE VIEW vw_DeviceHealth AS
SELECT 
    d.device_id,
    d.device_name,
    d.device_type,
    d.app_version,
    d.os_version,
    d.is_active,
    COUNT(DISTINCT i.incident_id) AS total_incidents,
    COUNT(DISTINCT dl.log_id) AS total_logs,
    MAX(dl.log_time) AS last_activity,
    CASE 
        WHEN COUNT(DISTINCT i.incident_id) > 5 THEN 'Critical'
        WHEN COUNT(DISTINCT i.incident_id) > 2 THEN 'Warning'
        ELSE 'Healthy'
    END AS device_status
FROM devices d
LEFT JOIN incidents i ON d.device_id = i.device_id
LEFT JOIN device_logs dl ON d.device_id = dl.device_id
GROUP BY d.device_id;
SELECT * FROM vw_DeviceHealth WHERE device_status = 'Critical';