{{
    config(
        materialized='incremental',
        incremental_strategy='merge',
        unique_key='BUS_ID',
        on_schema_change='sync_all_columns'
    )
}}

WITH SOURCE_DATA AS (

    SELECT *
    FROM {{ ref('stg_bus_details') }}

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