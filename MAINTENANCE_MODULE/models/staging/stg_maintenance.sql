{{ config(materialized='view') }}

WITH SOURCE_DATA AS (

    SELECT *
    FROM {{ source('bus_maintenance_bronze', 'MAINTENANCE_CLEAN') }}

),

STANDARDIZED AS (

    SELECT
        TRIM(MAINTENANCE_ID) AS MAINTENANCE_ID,
        TRIM(BUS_ID) AS BUS_ID,

        MAINTENANCE_DATE,

        {{ standardize_text('MAINTENANCE_TYPE') }} AS MAINTENANCE_TYPE,

        {{ standardize_text('BREAKDOWN_TYPE') }} AS BREAKDOWN_TYPE,

        MAINTENANCE_COST,
        FUEL_LITERS,
        FUEL_COST,
        DOWNTIME_HOURS,

        {{ standardize_text('MAINTENANCE_STATUS') }} AS MAINTENANCE_STATUS,

        ROUND(
            (MAINTENANCE_COST + FUEL_COST), 2
        ) AS TOTAL_OPERATIONAL_COST,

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
            MAINTENANCE_ID,
            BUS_ID,
            MAINTENANCE_DATE,
            MAINTENANCE_TYPE,
            BREAKDOWN_TYPE,
            MAINTENANCE_COST,
            FUEL_LITERS,
            FUEL_COST,
            DOWNTIME_HOURS,
            MAINTENANCE_STATUS,
            UPDATED_AT

        ORDER BY
            LOAD_TIMESTAMP DESC,
            SOURCE_FILE_NAME DESC,
            SOURCE_ROW_NUMBER DESC

    ) = 1

)

SELECT *
FROM DEDUPLICATED