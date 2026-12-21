
  
    



create or replace transient  table BUS_BOOKING_DB.BUS_GOLD.dim_bus_details
    
    
    
    
    as (

WITH BUS_HISTORY AS (

    SELECT *
    FROM BUS_BOOKING_DB.BUS_GOLD.bus_details_snapshot

)

SELECT
    DBT_SCD_ID AS BUS_KEY,

    BUS_ID,
    BUS_NUMBER,
    BUS_TYPE,
    SEATING_CAPACITY,
    OPERATOR_NAME,
    BUS_STATUS,

    DBT_VALID_FROM AS VALID_FROM,
    DBT_VALID_TO AS VALID_TO,

    CASE
        WHEN DBT_VALID_TO IS NULL THEN 'Y'
        ELSE 'N'
    END AS IS_CURRENT

FROM BUS_HISTORY
    )
;



  