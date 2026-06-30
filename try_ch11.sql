--try it yourself exercises for ch11

/*
SELECT corr(median_hh_income, pct_masters_higher)
    AS masters_income_r
FROM acs_2014_2018_stats;


SELECT year, month, soybeans_export_value,
    round(   
       avg(soybeans_export_value) 
            OVER(ORDER BY year, month 
                 ROWS BETWEEN 11 PRECEDING AND CURRENT ROW), 0)
       AS twelve_month_avg
FROM us_exports
ORDER BY year, month;



SELECT year, month, soybeans_export_value,
    round(
       avg(soybeans_export_value)
            OVER(ORDER BY year, month
                 ROWS BETWEEN 11 PRECEDING AND CURRENT ROW), 0)
       AS twelve_month_avg
FROM us_exports
ORDER BY year, month;

*/

WITH per1k AS (
    SELECT
        libname,
        visits,
        round((visits::numeric / popu_lsa) *1000, 2) AS vp1k,
        popu_lsa
    FROM pls_fy2018_libraries
)
SELECT *,
    rank() OVER (ORDER BY vp1k DESC)
FROM per1k
WHERE popu_lsa > 250000;

/*

WHERE libname LIKE 'PIMA%';


ORDER BY category, rank() OVER (PARTITION BY category
        ORDER BY unit_sales;
*/
