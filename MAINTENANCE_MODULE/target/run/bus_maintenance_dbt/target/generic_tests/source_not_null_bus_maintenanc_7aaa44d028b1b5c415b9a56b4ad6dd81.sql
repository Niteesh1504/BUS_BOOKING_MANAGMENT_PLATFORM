
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select MAINTENANCE_ID
from BUS_BOOKING_DB.MAINTENANCE_BRONZE.MAINTENANCE_CLEAN
where MAINTENANCE_ID is null



  
  
      
    ) dbt_internal_test