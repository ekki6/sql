--try yourself exercises for chapter 09
--1. below works for q1, just :%s/visits/totstaff/gc
/*
SELECT pls18.stabr,
       sum(pls18.totstaff) AS totstaff_2018,
       sum(pls17.totstaff) AS totstaff_2017,
       sum(pls16.totstaff) AS totstaff_2016,
       round( (sum(pls18.totstaff::numeric) - sum(pls17.totstaff)) /
            sum(pls17.totstaff) * 100, 1 ) AS chg_2018_17,
       round( (sum(pls17.totstaff::numeric) - sum(pls16.totstaff)) /
            sum(pls16.totstaff) * 100, 1 ) AS chg_2017_16
FROM pls_fy2018_libraries pls18
       JOIN pls_fy2017_libraries pls17 ON pls18.fscskey = pls17.fscskey
       JOIN pls_fy2016_libraries pls16 ON pls18.fscskey = pls16.fscskey
WHERE pls18.totstaff >= 0
       AND pls17.totstaff >= 0
       AND pls16.totstaff >= 0
GROUP BY pls18.stabr
ORDER BY chg_2018_17 DESC;
--2

SELECT pls18.obereg,
       sum(pls18.visits) AS visits_2018,
       sum(pls17.visits) AS visits_2017,
       sum(pls16.visits) AS visits_2016,
       round( (sum(pls18.visits::numeric) - sum(pls17.visits)) /
            sum(pls17.visits) * 100, 1 ) AS chg_2018_17,
       round( (sum(pls17.visits::numeric) - sum(pls16.visits)) /
            sum(pls16.visits) * 100, 1 ) AS chg_2017_16
FROM pls_fy2018_libraries pls18
       JOIN pls_fy2017_libraries pls17 ON pls18.fscskey = pls17.fscskey
       JOIN pls_fy2016_libraries pls16 ON pls18.fscskey = pls16.fscskey
WHERE pls18.visits >= 0
       AND pls17.visits >= 0
       AND pls16.visits >= 0
GROUP BY pls18.obereg
ORDER BY chg_2018_17 DESC;


CREATE TABLE oreg (
    obereg text PRIMARY KEY,
    rname text NOT NULL
);

INSERT INTO oreg (obereg, rname)
VALUES 
    ('01', 'New England'),
    ('02', 'Mid East'),
    ('03', 'Great Lakes'),
    ('04', 'Plains'),
    ('05', 'South East'),
    ('06', 'South West'),
    ('07', 'Rocky Mountains'),
    ('08', 'Far West');



SELECT oreg.rname,
       sum(pls18.visits) AS visits_2018,
       sum(pls17.visits) AS visits_2017,
       sum(pls16.visits) AS visits_2016,
       round( (sum(pls18.visits::numeric) - sum(pls17.visits)) /
            sum(pls17.visits) * 100, 1 ) AS chg_2018_17,
       round( (sum(pls17.visits::numeric) - sum(pls16.visits)) /
            sum(pls16.visits) * 100, 1 ) AS chg_2017_16
FROM pls_fy2018_libraries pls18
       INNER JOIN pls_fy2017_libraries pls17 ON pls18.fscskey = pls17.fscskey
       INNER JOIN pls_fy2016_libraries pls16 ON pls18.fscskey = pls16.fscskey
       INNER JOIN oreg ON pls18.obereg = oreg.obereg
WHERE pls18.visits >= 0
       AND pls17.visits >= 0
       AND pls16.visits >= 0
GROUP BY oreg.rname
ORDER BY chg_2018_17 DESC;


SELECT
    COALESCE(pls18.libname, pls17.libname, pls16.libname) AS name,
    COALESCE(pls18.city,    pls17.city,    pls16.city)    AS city,
    COALESCE(pls18.stabr,   pls17.stabr,   pls16.stabr)   AS state,
    CASE
        WHEN pls16.fscskey IS NOT NULL THEN '2016'
    END AS e2016,

    CASE
        WHEN pls17.fscskey IS NOT NULL THEN '2017'
    END AS e2017,

    CASE
        WHEN pls18.fscskey IS NOT NULL THEN '2018'
    END AS e2018


FROM pls_fy2018_libraries AS pls18
       FULL OUTER JOIN pls_fy2017_libraries AS pls17
       ON pls18.fscskey = pls17.fscskey
       FULL OUTER JOIN pls_fy2016_libraries AS pls16
       ON COALESCE(pls18.fscskey, pls17.fscskey) = pls16.fscskey
WHERE  (pls16.fscskey IS NULL)
       OR (pls17.fscskey IS NULL)
       OR (pls18.fscskey IS NULL)
ORDER BY 
    COALESCE(pls18.stabr,   pls17.stabr,   pls16.stabr),
    COALESCE(pls18.city,    pls17.city,    pls16.city);

*/

SELECT
    COALESCE(pls18.libname, pls17.libname, pls16.libname) AS name,
    COALESCE(pls18.city,    pls17.city,    pls16.city)    AS city,
    COALESCE(pls18.stabr,   pls17.stabr,   pls16.stabr)   AS state,
    pls16.fscskey AS e2016,
    pls17.fscskey AS e2017,
    pls18.fscskey AS e2018
FROM pls_fy2018_libraries AS pls18
       FULL OUTER JOIN pls_fy2017_libraries AS pls17
       ON pls18.fscskey = pls17.fscskey
       FULL OUTER JOIN pls_fy2016_libraries AS pls16
       ON COALESCE(pls18.fscskey, pls17.fscskey) = pls16.fscskey
WHERE  (pls16.fscskey IS NULL)
       OR (pls17.fscskey IS NULL)
       OR (pls18.fscskey IS NULL)
ORDER BY 
    COALESCE(pls18.stabr,   pls17.stabr,   pls16.stabr),
    COALESCE(pls18.city,    pls17.city,    pls16.city);

