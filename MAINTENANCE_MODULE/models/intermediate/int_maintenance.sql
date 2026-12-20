{{
    config(
        materialized='incremental',
        incremental_strategy='merge',
        unique_key='MAINTENANCE_ID',
        on_schema_change='sync_all_columns'
    )
}}

WITH SOURCE_DATA AS (

    SELECT *
    FROM {{ ref('stg_maintenance') }}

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

LATEST_MAINTENANCE AS (

    SELECT *
    FROM NEW_OR_CHANGED_RECORDS

    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY MAINTENANCE_ID
        ORDER BY
            UPDATED_AT DESC,
            LOAD_TIMESTAMP DESC,
            SOURCE_ROW_NUMBER DESC
    ) = 1

)

SELECT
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
    TOTAL_OPERATIONAL_COST,
    UPDATED_AT,
    SOURCE_BATCH,
    SOURCE_FILE_NAME,
    SOURCE_ROW_NUMBER,
    LOAD_TIMESTAMP,
    SOURCE_SYSTEM

FROM LATEST_MAINTENANCE