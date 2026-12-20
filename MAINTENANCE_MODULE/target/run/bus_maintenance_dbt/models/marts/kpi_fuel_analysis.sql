
  
    



create or replace transient  table BUS_BOOKING_DB.MAINTENANCE_DBT_DEV_MAINTENANCE_GOLD.kpi_fuel_analysis
    
    
    
    
    as (

WITH SOURCE_DATA AS (

    SELECT *
    FROM BUS_BOOKING_DB.MAINTENANCE_DBT_DEV_MAINTENANCE_GOLD.fact_maintenance

),

FUEL_KPI AS (

    SELECT

        SUM(FUEL_LITERS)
            AS TOTAL_FUEL_CONSUMPTION,

        SUM(FUEL_COST)
            AS TOTAL_FUEL_COST,

        ROUND(
            AVG(FUEL_LITERS), 2
        ) AS AVG_FUEL_CONSUMPTION,

        ROUND(
            AVG(FUEL_COST), 2
        ) AS AVG_FUEL_COST,

        ROUND(
            SUM(FUEL_COST) /
            NULLIF(SUM(FUEL_LITERS), 0), 2
        ) AS AVG_FUEL_COST_PER_LITER,

        MAX(FUEL_COST)
            AS MAX_FUEL_COST,

        MIN(FUEL_COST)
            AS MIN_FUEL_COST

    FROM SOURCE_DATA

)

SELECT *
FROM FUEL_KPI
    )
;



  