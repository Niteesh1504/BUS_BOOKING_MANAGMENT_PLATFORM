
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        MAINTENANCE_BUS_FLAG as value_field,
        count(*) as n_records

    from BUS_BOOKING_DB.BUS_GOLD.fact_bus_operations
    group by MAINTENANCE_BUS_FLAG

)

select *
from all_values
where value_field not in (
    '0','1'
)



  
  
      
    ) dbt_internal_test