
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select BUS_ID
from BUS_BOOKING_DB.BUS_BRONZE.BUS_DETAILS_CLEAN
where BUS_ID is null



  
  
      
    ) dbt_internal_test