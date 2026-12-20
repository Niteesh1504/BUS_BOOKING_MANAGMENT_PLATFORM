
  
    



create or replace transient  table BUS_BOOKING_DB.MAINTENANCE_DBT_DEV_MAINTENANCE_GOLD.kpi_datewise_maintenance
    
    
    
    
    as (

WITH SOURCE_DATA AS (

    SELECT
        F.*,
        D.YEAR,
        D.QUARTER,
        D.MONTH,
        D.MONTH_NAME

    FROM BUS_BOOKING_DB.MAINTENANCE_DBT_DEV_MAINTENANCE_GOLD.fact_maintenance F

    LEFT JOIN BUS_BOOKING_DB.MAINTENANCE_DBT_DEV_MAINTENANCE_GOLD.dim_date D
        ON F.DATE_KEY = D.DATE_KEY

),

DATE_KPIS AS (

    SELECT

        YEAR,
        QUARTER,
        MONTH,
        MONTH_NAME,

        COUNT(*) AS TOTAL_MAINTENANCE_EVENTS,

        SUM(MAINTENANCE_COST)
            AS TOTAL_MAINTENANCE_COST,

        SUM(FUEL_COST)
            AS TOTAL_FUEL_COST,

        SUM(FUEL_LITERS)
            AS TOTAL_FUEL_CONSUMPTION,

        SUM(DOWNTIME_HOURS)
            AS TOTAL_DOWNTIME_HOURS,

        SUM(TOTAL_OPERATIONAL_COST)
            AS TOTAL_OPERATIONAL_COST,

        ROUND(
            AVG(MAINTENANCE_COST), 2
        ) AS AVG_MAINTENANCE_COST,

        ROUND(
            AVG(DOWNTIME_HOURS), 2
        ) AS AVG_DOWNTIME_HOURS

    FROM SOURCE_DATA

    GROUP BY
        YEAR,
        QUARTER,
        MONTH,
        MONTH_NAME

)

SELECT *
FROM DATE_KPIS
    )
;



  