{{ config(materialized='view') }}

WITH SOURCE_DATA AS (

    SELECT *
    FROM {{ source('trip_bronze', 'TRIP_DETAILS_CLEAN') }}

),

STANDARDIZED AS (

    SELECT
        TRIM(TRIP_ID) AS TRIP_ID,
        TRIM(BUS_ID) AS BUS_ID,
        TRIM(ROUTE_ID) AS ROUTE_ID,

        {{ standardize_text('SOURCE_CITY') }} AS SOURCE_CITY,
        {{ standardize_text('DESTINATION_CITY') }} AS DESTINATION_CITY,

        DISTANCE_KM,
        SCHEDULED_DEPARTURE,
        SCHEDULED_ARRIVAL,

        ACTUAL_DEPARTURE,
        ACTUAL_ARRIVAL,

        {{ standardize_text('TRIP_STATUS') }} AS TRIP_STATUS,

        UPDATED_AT,

        SOURCE_BATCH,
        SOURCE_FILE_NAME,
        SOURCE_ROW_NUMBER,
        LOAD_TIMESTAMP,
        SOURCE_SYSTEM

    FROM SOURCE_DATA

),

DEDUPLICATED AS (

    SELECT *

    FROM STANDARDIZED

    QUALIFY ROW_NUMBER() OVER (

        PARTITION BY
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
            UPDATED_AT

        ORDER BY
            LOAD_TIMESTAMP DESC,
            SOURCE_FILE_NAME DESC,
            SOURCE_ROW_NUMBER DESC

    ) = 1

)

SELECT *
FROM DEDUPLICATED