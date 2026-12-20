{{ config(materialized='table') }}

WITH SOURCE_DATA AS (

    SELECT *
    FROM {{ ref('int_maintenance') }}

),

FACT_DATA AS (

    SELECT

        TRY_TO_NUMBER(
            REGEXP_SUBSTR(M.MAINTENANCE_ID, '[0-9]+')
        ) AS MAINTENANCE_ID,

        B.BUS_KEY,

        DM.MAINTENANCE_KEY,

        D.DATE_KEY,

        F.FUEL_KEY,

        M.MAINTENANCE_COST,

        M.FUEL_LITERS,

        M.FUEL_COST,

        M.DOWNTIME_HOURS,

        M.TOTAL_OPERATIONAL_COST

    FROM SOURCE_DATA M

    LEFT JOIN {{ ref('dim_bus') }} B
        ON M.BUS_ID = B.BUS_ID

    LEFT JOIN {{ ref('dim_maintenance') }} DM
        ON M.MAINTENANCE_TYPE = DM.MAINTENANCE_TYPE
        AND M.BREAKDOWN_TYPE = DM.BREAKDOWN_TYPE
        AND M.MAINTENANCE_STATUS = DM.MAINTENANCE_STATUS

    LEFT JOIN {{ ref('dim_date') }} D
        ON M.MAINTENANCE_DATE = D.MAINTENANCE_DATE

    LEFT JOIN {{ ref('dim_fuel') }} F
        ON (
            CASE
                WHEN M.FUEL_LITERS < 40 THEN 'LOW'
                WHEN M.FUEL_LITERS < 50 THEN 'MEDIUM'
                ELSE 'HIGH'
            END
        ) = F.FUEL_CONSUMPTION_CATEGORY

)

SELECT

    ROW_NUMBER() OVER (
        ORDER BY MAINTENANCE_ID
    ) AS MAINTENANCE_FACT_KEY,

    MAINTENANCE_ID,
    BUS_KEY,
    MAINTENANCE_KEY,
    DATE_KEY,
    FUEL_KEY,
    MAINTENANCE_COST,
    FUEL_LITERS,
    FUEL_COST,
    DOWNTIME_HOURS,
    TOTAL_OPERATIONAL_COST

FROM FACT_DATA