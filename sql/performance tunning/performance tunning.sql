-- نشوف إحصائيات عن الـ Indexes
SELECT 
    table_name,
    index_name,
    cardinality,
    (cardinality / (SELECT COUNT(*) FROM information_schema.tables WHERE table_name = 'users')) AS selectivity
FROM information_schema.statistics
WHERE table_schema = 'FitOps_DB'
ORDER BY table_name, index_name;