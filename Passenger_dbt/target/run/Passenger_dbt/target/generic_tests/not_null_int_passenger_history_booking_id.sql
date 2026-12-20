
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select booking_id
from BUS_BOOKING_DB.PASSENGER_SILVER.int_passenger_history
where booking_id is null



  
  
      
    ) dbt_internal_test