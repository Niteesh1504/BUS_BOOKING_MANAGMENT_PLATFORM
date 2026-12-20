
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select passenger_id
from BUS_BOOKING_DB.PASSENGER_SILVER.stg_passengers
where passenger_id is null



  
  
      
    ) dbt_internal_test