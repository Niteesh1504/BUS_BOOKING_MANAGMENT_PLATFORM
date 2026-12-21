
  
    



create or replace transient  table BUS_BOOKING_DB.BUS_SILVER.int_bus_details
    
    
    
    
    as (

WITH SOURCE_DATA AS (

    SELECT *
    FROM BUS_BOOKING_DB.BUS_SILVER.stg_bus_details

),

NEW_OR_CHANGED_RECORDS AS (

    SELECT *
    FROM SOURCE_DATA

    

),

LATEST_BUS AS (

    SELECT *
    FROM NEW_OR_CHANGED_RECORDS

    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY BUS_ID
        ORDER BY
            LOAD_TIMESTAMP DESC,
            SOURCE_FILE_NAME DESC,
            SOURCE_ROW_NUMBER DESC
    ) = 1

)

SELECT
    BUS_ID,
    BUS_NUMBER,
    BUS_TYPE,
    SEATING_CAPACITY,
    OPERATOR_NAME,
    BUS_STATUS,
    SOURCE_BATCH,
    SOURCE_FILE_NAME,
    SOURCE_ROW_NUMBER,
    LOAD_TIMESTAMP,
    SOURCE_SYSTEM

FROM LATEST_BUS
    )
;



  