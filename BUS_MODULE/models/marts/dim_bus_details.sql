{{
    config(
        materialized='table',
        schema='BUS_GOLD'
    )
}}

WITH BUS_HISTORY AS (

    SELECT *
    FROM {{ ref('bus_details_snapshot') }}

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