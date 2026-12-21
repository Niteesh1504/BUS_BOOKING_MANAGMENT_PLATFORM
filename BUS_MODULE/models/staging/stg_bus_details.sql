{{ config(materialized='view') }}

WITH SOURCE_DATA AS (

    SELECT *
    FROM {{ source('bus_bronze', 'BUS_DETAILS_CLEAN') }}

),

STANDARDIZED AS (

    SELECT
        TRIM(BUS_ID) AS BUS_ID,
        UPPER(TRIM(BUS_NUMBER)) AS BUS_NUMBER,
        {{ standardize_text('BUS_TYPE') }} AS BUS_TYPE,
        SEATING_CAPACITY,
        {{ standardize_text('OPERATOR_NAME') }} AS OPERATOR_NAME,
        {{ standardize_text('BUS_STATUS') }} AS BUS_STATUS,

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
            BUS_ID,
            BUS_NUMBER,
            BUS_TYPE,
            SEATING_CAPACITY,
            OPERATOR_NAME,
            BUS_STATUS

        ORDER BY
            LOAD_TIMESTAMP DESC,
            SOURCE_FILE_NAME DESC,
            SOURCE_ROW_NUMBER DESC

    ) = 1

)

SELECT *
FROM DEDUPLICATED