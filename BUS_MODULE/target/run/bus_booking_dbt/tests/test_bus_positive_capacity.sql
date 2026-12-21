
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  SELECT *
FROM BUS_BOOKING_DB.BUS_GOLD.dim_bus_details
WHERE SEATING_CAPACITY IS NULL
   OR SEATING_CAPACITY <= 0
  
  
      
    ) dbt_internal_test