
  
    



create or replace transient  table BUS_BOOKING_DB.PASSENGER_SILVER.stg_passengers
    
    
    
    
    as (


WITH SOURCE_DATA AS (

    SELECT
        TRIM(BOOKING_ID) AS BOOKING_ID,

        TRIM(TRIP_ID) AS TRIP_ID,

        TRIM(PASSENGER_ID) AS PASSENGER_ID,

        INITCAP(TRIM(PASSENGER_NAME)) AS PASSENGER_NAME,
        TRIM(PHONE_NO) AS PHONE_NO,
       
        LOWER(TRIM(EMAIL_ID)) AS EMAIL_ID,

        COALESCE(
            TRY_TO_TIMESTAMP_NTZ(
                TRIM(TO_VARCHAR(BOOKING_DATE)),
                'MM/DD/YYYY HH24:MI'
            ),
            TRY_TO_TIMESTAMP_NTZ(
                TRIM(TO_VARCHAR(BOOKING_DATE))
            )
        ) AS BOOKING_DATE,

        UPPER(TRIM(SEAT_NUMBER)) AS SEAT_NUMBER,

        TRY_TO_DECIMAL(
            TO_VARCHAR(TICKET_PRICE), 12, 2
        ) AS TICKET_PRICE,

        UPPER(TRIM(BOOKING_STATUS)) AS BOOKING_STATUS,

        COALESCE(
            TRY_TO_TIMESTAMP_NTZ(
                TRIM(TO_VARCHAR(UPDATED_AT)),
                'MM/DD/YYYY HH24:MI'
            ),
            TRY_TO_TIMESTAMP_NTZ(
                TRIM(TO_VARCHAR(UPDATED_AT))
            )
        ) AS UPDATED_AT,

        TRIM(PAYMENT_ID) AS PAYMENT_ID,

        COALESCE(
            TRY_TO_TIMESTAMP_NTZ(
                TRIM(TO_VARCHAR(PAYMENT_DATE)),
                'MM/DD/YYYY HH24:MI'
            ),
            TRY_TO_TIMESTAMP_NTZ(
                TRIM(TO_VARCHAR(PAYMENT_DATE))
            )
        ) AS PAYMENT_DATE,

        UPPER(TRIM(PAYMENT_METHOD)) AS PAYMENT_METHOD,

        UPPER(TRIM(PAYMENT_STATUS)) AS PAYMENT_STATUS,

        SOURCE_BATCH,

        SOURCE_FILE_NAME,

        SOURCE_ROW_NUMBER,

        LOAD_TIMESTAMP,

        SOURCE_SYSTEM

    FROM BUS_BOOKING_DB.PASSENGER_BRONZE.passengers_revenue_valid

),

RANKED_DATA AS (

    SELECT *

    FROM SOURCE_DATA

    QUALIFY ROW_NUMBER() OVER (

        PARTITION BY BOOKING_ID, UPDATED_AT

        ORDER BY
            LOAD_TIMESTAMP DESC NULLS LAST,
            SOURCE_ROW_NUMBER DESC NULLS LAST

    ) = 1

),

HISTORY_DATA AS (

    SELECT
        *,

        UPDATED_AT AS VALID_FROM,

        LEAD(UPDATED_AT) OVER (

            PARTITION BY BOOKING_ID

            ORDER BY UPDATED_AT ASC

        ) AS VALID_TO,

        ROW_NUMBER() OVER (

            PARTITION BY BOOKING_ID

            ORDER BY UPDATED_AT DESC

        ) AS CURRENT_RANK

    FROM RANKED_DATA

)

SELECT
    * EXCLUDE (CURRENT_RANK),

    CASE
        WHEN CURRENT_RANK = 1 THEN TRUE
        ELSE FALSE
    END AS IS_CURRENT

FROM HISTORY_DATA
    )
;



  