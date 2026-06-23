WITH feature_diffs AS (
  SELECT 'v1'  AS feature, ROUND(ABS(AVG(v1)  FILTER(WHERE class=1) - AVG(v1)  FILTER(WHERE class=0)), 3) AS diff FROM transactions UNION ALL
  SELECT 'v2' , ROUND(ABS(AVG(v2)  FILTER(WHERE class=1) - AVG(v2)  FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v3' , ROUND(ABS(AVG(v3)  FILTER(WHERE class=1) - AVG(v3)  FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v4' , ROUND(ABS(AVG(v4)  FILTER(WHERE class=1) - AVG(v4)  FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v5' , ROUND(ABS(AVG(v5)  FILTER(WHERE class=1) - AVG(v5)  FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v6' , ROUND(ABS(AVG(v6)  FILTER(WHERE class=1) - AVG(v6)  FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v7' , ROUND(ABS(AVG(v7)  FILTER(WHERE class=1) - AVG(v7)  FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v8' , ROUND(ABS(AVG(v8)  FILTER(WHERE class=1) - AVG(v8)  FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v9' , ROUND(ABS(AVG(v9)  FILTER(WHERE class=1) - AVG(v9)  FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v10', ROUND(ABS(AVG(v10) FILTER(WHERE class=1) - AVG(v10) FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v11', ROUND(ABS(AVG(v11) FILTER(WHERE class=1) - AVG(v11) FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v12', ROUND(ABS(AVG(v12) FILTER(WHERE class=1) - AVG(v12) FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v13', ROUND(ABS(AVG(v13) FILTER(WHERE class=1) - AVG(v13) FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v14', ROUND(ABS(AVG(v14) FILTER(WHERE class=1) - AVG(v14) FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v15', ROUND(ABS(AVG(v15) FILTER(WHERE class=1) - AVG(v15) FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v16', ROUND(ABS(AVG(v16) FILTER(WHERE class=1) - AVG(v16) FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v17', ROUND(ABS(AVG(v17) FILTER(WHERE class=1) - AVG(v17) FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v18', ROUND(ABS(AVG(v18) FILTER(WHERE class=1) - AVG(v18) FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v19', ROUND(ABS(AVG(v19) FILTER(WHERE class=1) - AVG(v19) FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v20', ROUND(ABS(AVG(v20) FILTER(WHERE class=1) - AVG(v20) FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v21', ROUND(ABS(AVG(v21) FILTER(WHERE class=1) - AVG(v21) FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v22', ROUND(ABS(AVG(v22) FILTER(WHERE class=1) - AVG(v22) FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v23', ROUND(ABS(AVG(v23) FILTER(WHERE class=1) - AVG(v23) FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v24', ROUND(ABS(AVG(v24) FILTER(WHERE class=1) - AVG(v24) FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v25', ROUND(ABS(AVG(v25) FILTER(WHERE class=1) - AVG(v25) FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v26', ROUND(ABS(AVG(v26) FILTER(WHERE class=1) - AVG(v26) FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v27', ROUND(ABS(AVG(v27) FILTER(WHERE class=1) - AVG(v27) FILTER(WHERE class=0)), 3) FROM transactions UNION ALL
  SELECT 'v28', ROUND(ABS(AVG(v28) FILTER(WHERE class=1) - AVG(v28) FILTER(WHERE class=0)), 3) FROM transactions
)
SELECT feature, diff 
FROM feature_diffs 
ORDER BY diff DESC 
LIMIT 5;