
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select UPDATED_AT
from BUS_BOOKING_DB.MAINTENANCE_DBT_DEV.int_maintenance
where UPDATED_AT is null



  
  
      
    ) dbt_internal_test