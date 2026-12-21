{{
    config(
        materialized='incremental',
        incremental_strategy='merge',
        unique_key='TRIP_ID',
        on_schema_change='sync_all_columns'
    )
}}

WITH SOURCE_DATA AS (

    SELECT *
    FROM {{ ref('stg_trip_details') }}

),

NEW_OR_CHANGED_RECORDS AS (

    SELECT *
    FROM SOURCE_DATA

    {% if is_incremental() %}

    WHERE LOAD_TIMESTAMP > (
        SELECT COALESCE(
            MAX(LOAD_TIMESTAMP),
            '1900-01-01'::TIMESTAMP_LTZ
        )
        FROM {{ this }}
    )

    {% endif %}

),

LATEST_TRIP AS (

    SELECT *
    FROM NEW_OR_CHANGED_RECORDS

    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY TRIP_ID
        ORDER BY
            UPDATED_AT DESC,
            LOAD_TIMESTAMP DESC,
            SOURCE_ROW_NUMBER DESC
    ) = 1

)

SELECT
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
    UPDATED_AT,
    SOURCE_BATCH,
    SOURCE_FILE_NAME,
    SOURCE_ROW_NUMBER,
    LOAD_TIMESTAMP,
    SOURCE_SYSTEM

FROM LATEST_TRIP