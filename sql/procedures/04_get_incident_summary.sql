-- =====================================================
-- Stored Procedure: Get_Incident_Summary
-- Description: Comprehensive incident summary report
-- Author: Basma Ibrahim
-- Date: 2026-07-27
-- =====================================================

DELIMITER //

CREATE PROCEDURE Get_Incident_Summary(
    IN p_start_date DATE,
    IN p_end_date DATE,
    IN p_severity VARCHAR(20)  -- 'All', 'Critical', 'High', 'Medium', 'Low'
)
BEGIN
    -- 1. Summary statistics
    SELECT 
        COUNT(*) AS total_incidents,
        COUNT(DISTINCT user_id) AS affected_users,
        COUNT(CASE WHEN status IN ('New', 'Open', 'In Progress') THEN 1 END) AS open_incidents,
        COUNT(CASE WHEN status IN ('Resolved', 'Closed') THEN 1 END) AS resolved_incidents,
        ROUND(AVG(CASE 
            WHEN resolved_at IS NOT NULL AND reported_at IS NOT NULL 
            THEN DATEDIFF(resolved_at, reported_at) 
            ELSE NULL 
        END), 2) AS avg_resolution_days,
        MAX(CASE 
            WHEN resolved_at IS NOT NULL AND reported_at IS NOT NULL 
            THEN DATEDIFF(resolved_at, reported_at) 
            ELSE NULL 
        END) AS max_resolution_days,
        MIN(CASE 
            WHEN resolved_at IS NOT NULL AND reported_at IS NOT NULL 
            THEN DATEDIFF(resolved_at, reported_at) 
            ELSE NULL 
        END) AS min_resolution_days
    FROM incidents
    WHERE DATE(reported_at) BETWEEN p_start_date AND p_end_date
        AND (p_severity = 'All' OR severity = p_severity);
    
    -- 2. Incidents by severity
    SELECT 
        severity,
        COUNT(*) AS count,
        ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM incidents 
            WHERE DATE(reported_at) BETWEEN p_start_date AND p_end_date
                AND (p_severity = 'All' OR severity = p_severity)), 2) AS percentage,
        COUNT(CASE WHEN status IN ('Resolved', 'Closed') THEN 1 END) AS resolved_count,
        ROUND(COUNT(CASE WHEN status IN ('Resolved', 'Closed') THEN 1 END) * 100.0 / COUNT(*), 2) AS resolution_rate
    FROM incidents
    WHERE DATE(reported_at) BETWEEN p_start_date AND p_end_date
        AND (p_severity = 'All' OR severity = p_severity)
    GROUP BY severity
    ORDER BY FIELD(severity, 'Critical', 'High', 'Medium', 'Low');
    
    -- 3. Top 5 incident types
    SELECT 
        issue_type,
        COUNT(*) AS count,
        ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM incidents 
            WHERE DATE(reported_at) BETWEEN p_start_date AND p_end_date
                AND (p_severity = 'All' OR severity = p_severity)), 2) AS percentage,
        AVG(CASE 
            WHEN resolved_at IS NOT NULL AND reported_at IS NOT NULL 
            THEN DATEDIFF(resolved_at, reported_at) 
            ELSE NULL 
        END) AS avg_resolution_days
    FROM incidents
    WHERE DATE(reported_at) BETWEEN p_start_date AND p_end_date
        AND (p_severity = 'All' OR severity = p_severity)
    GROUP BY issue_type
    ORDER BY count DESC
    LIMIT 5;
    
    -- 4. Daily trend (last 30 days)
    SELECT 
        DATE(reported_at) AS incident_date,
        COUNT(*) AS total_incidents,
        COUNT(CASE WHEN status IN ('Resolved', 'Closed') THEN 1 END) AS resolved_incidents
    FROM incidents
    WHERE DATE(reported_at) BETWEEN DATE_SUB(p_end_date, INTERVAL 30 DAY) AND p_end_date
        AND (p_severity = 'All' OR severity = p_severity)
    GROUP BY DATE(reported_at)
    ORDER BY incident_date DESC
    LIMIT 30;
    
    -- 5. Users with most incidents (Top 10)
    SELECT 
        u.user_id,
        u.first_name,
        u.last_name,
        u.email,
        COUNT(i.incident_id) AS incident_count,
        COUNT(CASE WHEN i.status IN ('Resolved', 'Closed') THEN 1 END) AS resolved_count,
        COUNT(CASE WHEN i.status IN ('New', 'Open', 'In Progress') THEN 1 END) AS open_count
    FROM users u
    JOIN incidents i ON u.user_id = i.user_id
    WHERE DATE(i.reported_at) BETWEEN p_start_date AND p_end_date
        AND (p_severity = 'All' OR i.severity = p_severity)
    GROUP BY u.user_id
    ORDER BY incident_count DESC
    LIMIT 10;
    
END //

DELIMITER ;
-- 1. تقرير شامل لآخر شهر (كل المستويات)
CALL Get_Incident_Summary('2026-07-01', '2026-07-27', 'All');

-- 2. تقارير الحالات الخطيرة فقط
CALL Get_Incident_Summary('2026-07-01', '2026-07-27', 'Critical');

-- 3. تقارير الحالات العالية
CALL Get_Incident_Summary('2026-07-01', '2026-07-27', 'High');