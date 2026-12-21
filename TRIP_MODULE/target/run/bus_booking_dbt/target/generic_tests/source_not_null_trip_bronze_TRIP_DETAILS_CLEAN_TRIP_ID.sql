
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select TRIP_ID
from BUS_BOOKING_DB.TRIP_BRONZE.TRIP_DETAILS_CLEAN
where TRIP_ID is null



  
  
      
    ) dbt_internal_test