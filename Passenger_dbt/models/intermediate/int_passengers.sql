
{{
    config(
        materialized='incremental',
        incremental_strategy='merge',
        unique_key='BOOKING_ID',
        on_schema_change='sync_all_columns'
    )
}}

WITH SOURCE_DATA AS (

    SELECT *
    FROM {{ ref('stg_passengers') }}

),

NEW_OR_CHANGED_RECORDS AS (

    SELECT *
    FROM SOURCE_DATA

    {% if is_incremental() %}

    WHERE LOAD_TIMESTAMP >= (
        SELECT COALESCE(
            DATEADD(
                HOUR,
                -24,
                MAX(LOAD_TIMESTAMP)
            ),
            '1900-01-01'::TIMESTAMP_NTZ
        )
        FROM {{ this }}
    )

    {% endif %}

),

LATEST_PASSENGER AS (

    SELECT *
    FROM NEW_OR_CHANGED_RECORDS

    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY BOOKING_ID
        ORDER BY
            UPDATED_AT DESC NULLS LAST,
            LOAD_TIMESTAMP DESC NULLS LAST,
            SOURCE_ROW_NUMBER DESC NULLS LAST
    ) = 1

)

SELECT
    BOOKING_ID,
    TRIP_ID,
    PASSENGER_ID,
    PASSENGER_NAME,
    PHONE_NO,
    EMAIL_ID,
    BOOKING_DATE,
    SEAT_NUMBER,
    TICKET_PRICE,
    BOOKING_STATUS,
    UPDATED_AT,
    PAYMENT_ID,
    PAYMENT_DATE,
    PAYMENT_METHOD,
    PAYMENT_STATUS,
    SOURCE_BATCH,
    SOURCE_FILE_NAME,
    SOURCE_ROW_NUMBER,
    LOAD_TIMESTAMP,
    SOURCE_SYSTEM

FROM LATEST_PASSENGER
