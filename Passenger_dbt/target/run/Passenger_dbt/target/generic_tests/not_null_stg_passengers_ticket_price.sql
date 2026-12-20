
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select ticket_price
from BUS_BOOKING_DB.PASSENGER_SILVER.stg_passengers
where ticket_price is null



  
  
      
    ) dbt_internal_test