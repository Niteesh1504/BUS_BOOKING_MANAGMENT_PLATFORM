
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select BUS_KEY
from BUS_BOOKING_DB.BUS_GOLD.fact_bus_operations
where BUS_KEY is null



  
  
      
    ) dbt_internal_test