{{ config(materialized='table') }}

WITH SOURCE_DATA AS (

    SELECT DISTINCT
        MAINTENANCE_TYPE,
        BREAKDOWN_TYPE,
        MAINTENANCE_STATUS

    FROM {{ ref('int_maintenance') }}

),

DIMENSION_DATA AS (

    SELECT
        ROW_NUMBER() OVER (
            ORDER BY
                MAINTENANCE_TYPE,
                BREAKDOWN_TYPE,
                MAINTENANCE_STATUS
        ) AS MAINTENANCE_KEY,

        MAINTENANCE_TYPE,
        BREAKDOWN_TYPE,
        MAINTENANCE_STATUS

    FROM SOURCE_DATA

)

SELECT *
FROM DIMENSION_DATA