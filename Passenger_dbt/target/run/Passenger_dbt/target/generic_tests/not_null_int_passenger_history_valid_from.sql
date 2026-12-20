
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select valid_from
from BUS_BOOKING_DB.PASSENGER_SILVER.int_passenger_history
where valid_from is null



  
  
      
    ) dbt_internal_test