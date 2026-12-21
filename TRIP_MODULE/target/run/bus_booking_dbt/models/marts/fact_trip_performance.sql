
  
    



create or replace transient  table BUS_BOOKING_DB.TRIP_GOLD.fact_trip_performance
    
    
    
    
    as (

WITH CURRENT_TRIPS AS (

    SELECT *
    FROM BUS_BOOKING_DB.TRIP_GOLD.dim_trip_details
    WHERE IS_CURRENT = 'Y'

),

TRIP_METRICS AS (

    SELECT
        TRIP_KEY,
        TRIP_ID,
        BUS_ID,
        ROUTE_ID,

        SOURCE_CITY,
        DESTINATION_CITY,

        DISTANCE_KM,

        SCHEDULED_DEPARTURE,
        SCHEDULED_ARRIVAL,

        ACTUAL_DEPARTURE,
        ACTUAL_ARRIVAL,

        TRIP_STATUS,

        DATEDIFF(
            'MINUTE',
            SCHEDULED_DEPARTURE,
            ACTUAL_DEPARTURE
        ) AS DEPARTURE_DELAY_MINUTES,

        DATEDIFF(
            'MINUTE',
            SCHEDULED_ARRIVAL,
            ACTUAL_ARRIVAL
        ) AS ARRIVAL_DELAY_MINUTES,

        DATEDIFF(
            'MINUTE',
            SCHEDULED_DEPARTURE,
            SCHEDULED_ARRIVAL
        ) AS SCHEDULED_DURATION_MINUTES,

        DATEDIFF(
            'MINUTE',
            ACTUAL_DEPARTURE,
            ACTUAL_ARRIVAL
        ) AS ACTUAL_DURATION_MINUTES,

        CASE
            WHEN TRIP_STATUS = 'COMPLETED' THEN 1
            ELSE 0
        END AS COMPLETED_TRIP_FLAG,

        CASE
            WHEN TRIP_STATUS = 'CANCELLED' THEN 1
            ELSE 0
        END AS CANCELLED_TRIP_FLAG,

        CASE
            WHEN ACTUAL_DEPARTURE IS NULL THEN NULL
            WHEN ACTUAL_DEPARTURE <= SCHEDULED_DEPARTURE THEN 1
            ELSE 0
        END AS ON_TIME_DEPARTURE_FLAG,

        CASE
            WHEN ACTUAL_ARRIVAL IS NULL THEN NULL
            WHEN ACTUAL_ARRIVAL <= SCHEDULED_ARRIVAL THEN 1
            ELSE 0
        END AS ON_TIME_ARRIVAL_FLAG

    FROM CURRENT_TRIPS

)

SELECT *
FROM TRIP_METRICS
    )
;



  