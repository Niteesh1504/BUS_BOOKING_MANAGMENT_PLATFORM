
  
    



create or replace transient  table BUS_BOOKING_DB.MAINTENANCE_GOLD.kpi_maintenance_cost
    
    
    
    
    as (

WITH SOURCE_DATA AS (

    SELECT *
    FROM BUS_BOOKING_DB.MAINTENANCE_GOLD.fact_maintenance

),

MAINTENANCE_COST_KPI AS (

    SELECT

        COUNT(*) AS TOTAL_MAINTENANCE_EVENTS,

        SUM(MAINTENANCE_COST)
            AS TOTAL_MAINTENANCE_COST,

        ROUND(
            AVG(MAINTENANCE_COST), 2
        ) AS AVG_MAINTENANCE_COST,

        MAX(MAINTENANCE_COST)
            AS MAX_MAINTENANCE_COST,

        MIN(MAINTENANCE_COST)
            AS MIN_MAINTENANCE_COST

    FROM SOURCE_DATA

)

SELECT *
FROM MAINTENANCE_COST_KPI
    )
;



  