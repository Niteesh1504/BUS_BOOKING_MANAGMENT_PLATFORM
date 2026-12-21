
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  SELECT *
FROM BUS_BOOKING_DB.TRIP_GOLD.dim_trip_details
WHERE DISTANCE_KM IS NULL
   OR DISTANCE_KM <= 0
  
  
      
    ) dbt_internal_test