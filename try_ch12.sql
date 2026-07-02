/*
SELECT 
    vendor_id,
    tpep_pickup_datetime,
    tpep_dropoff_datetime,
    trip_distance,
    total_amount,
    (tpep_dropoff_datetime - tpep_pickup_datetime)
        AS duration
FROM nyc_yellow_taxi_trips
ORDER BY duration ASC
LIMIT 485;

SELECT ('2100-01-01 00:00:00 America/New_York'::timestamptz
    AT TIME ZONE 'Australia/Melbourne');


SELECT ('2100-01-01 00:00:00 America/New_York'::timestamptz
    AT TIME ZONE 'Africa/Johannesburg');

SELECT 
    corr(total_amount, (
        date_part('epoch', tpep_dropoff_datetime) - 
        date_part('epoch', tpep_pickup_datetime)
    )) AS corr,
    regr_r2(total_amount, (
        date_part('epoch', tpep_dropoff_datetime) - 
        date_part('epoch', tpep_pickup_datetime)
    )) AS r2
FROM nyc_yellow_taxi_trips
WHERE (tpep_dropoff_datetime- tpep_pickup_datetime) <=
    '3 hours'::interval;


        corr        |         r2         
--------------------+--------------------
 0.7984476279162854 | 0.6375186145251429
(1 row)


*/


SELECT 
    corr(trip_distance, total_amount),
    regr_r2(trip_distance, total_amount)
FROM nyc_yellow_taxi_trips;

/*

analysis=# \i try_ch12.sql 
        corr        |      regr_r2       
--------------------+--------------------
 0.8550218715992233 | 0.7310624009130388
(1 row)

books answer:
 amount_time_corr | amount_time_r2 | amount_distance_corr | amount_distance_r2 
------------------+----------------+----------------------+--------------------
             0.80 |           0.64 |                 0.86 |               0.73


*/





