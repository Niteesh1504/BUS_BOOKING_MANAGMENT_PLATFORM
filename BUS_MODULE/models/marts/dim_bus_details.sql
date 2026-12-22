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
    ROW_NUMBER() OVER (
        ORDER BY BUS_ID
    ) AS BUS_KEY,

    BUS_ID,
    BUS_NUMBER,
    BUS_TYPE,
    SEATING_CAPACITY,
    OPERATOR_NAME,
    BUS_STATUS,
    CASE
        WHEN DBT_VALID_TO IS NULL THEN 'Y'
        ELSE 'N'
    END AS IS_CURRENT

FROM BUS_HISTORY