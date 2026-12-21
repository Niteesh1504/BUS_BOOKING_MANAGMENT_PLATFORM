
  
    



create or replace transient  table BUS_BOOKING_DB.BUS_GOLD.fact_bus_operations
    
    
    
    
    as (

WITH CURRENT_BUSES AS (

    SELECT *
    FROM BUS_BOOKING_DB.BUS_GOLD.dim_bus_details
    WHERE IS_CURRENT = 'Y'

),

BUS_METRICS AS (

    SELECT
        BUS_KEY,
        BUS_ID,
        BUS_NUMBER,
        BUS_TYPE,
        OPERATOR_NAME,
        BUS_STATUS,

        SEATING_CAPACITY,

        CASE
            WHEN BUS_STATUS = 'ACTIVE' THEN 1
            ELSE 0
        END AS ACTIVE_BUS_FLAG,

        CASE
            WHEN BUS_STATUS = 'UNDER MAINTENANCE' THEN 1
            ELSE 0
        END AS MAINTENANCE_BUS_FLAG,

        CASE
            WHEN BUS_STATUS = 'ACTIVE'
                THEN SEATING_CAPACITY
            ELSE 0
        END AS AVAILABLE_SEATS,

        CASE
            WHEN BUS_STATUS = 'UNDER MAINTENANCE'
                THEN SEATING_CAPACITY
            ELSE 0
        END AS UNAVAILABLE_SEATS

    FROM CURRENT_BUSES

)

SELECT *
FROM BUS_METRICS
    )
;



  