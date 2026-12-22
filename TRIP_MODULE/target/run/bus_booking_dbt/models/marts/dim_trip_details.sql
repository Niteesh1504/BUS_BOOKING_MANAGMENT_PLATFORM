
  
    



create or replace transient  table BUS_BOOKING_DB.TRIP_GOLD.dim_trip_details
    
    
    
    
    as (

WITH TRIP_HISTORY AS (

    SELECT *
    FROM BUS_BOOKING_DB.TRIP_GOLD.trip_details_snapshot

)

SELECT
    ROW_NUMBER() OVER (
        ORDER BY TRIP_ID
    ) AS TRIP_KEY,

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
    CASE
        WHEN DBT_VALID_TO IS NULL THEN 'Y'
        ELSE 'N'
    END AS IS_CURRENT

FROM TRIP_HISTORY
    )
;



  