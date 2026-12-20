
  
    



create or replace transient  table BUS_BOOKING_DB.MAINTENANCE_DBT_DEV_MAINTENANCE_GOLD.dim_maintenance_type
    
    
    
    
    as (

WITH SOURCE_DATA AS (

    SELECT DISTINCT
        MAINTENANCE_TYPE,
        BREAKDOWN_TYPE,
        MAINTENANCE_STATUS

    FROM BUS_BOOKING_DB.MAINTENANCE_DBT_DEV.int_maintenance

),

DIMENSION_DATA AS (

    SELECT
        ROW_NUMBER() OVER (
            ORDER BY
                MAINTENANCE_TYPE,
                BREAKDOWN_TYPE,
                MAINTENANCE_STATUS
        ) AS MAINTENANCE_KEY,

        MAINTENANCE_TYPE,
        BREAKDOWN_TYPE,
        MAINTENANCE_STATUS

    FROM SOURCE_DATA

)

SELECT *
FROM DIMENSION_DATA
    )
;



  