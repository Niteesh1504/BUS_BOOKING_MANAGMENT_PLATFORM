
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select TRIP_KEY
from BUS_BOOKING_DB.TRIP_GOLD.dim_trip_details
where TRIP_KEY is null



  
  
      
    ) dbt_internal_test