
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  SELECT *
FROM BUS_BOOKING_DB.MAINTENANCE_DBT_DEV.int_maintenance
WHERE downtime_hours < 0
  
  
      
    ) dbt_internal_test