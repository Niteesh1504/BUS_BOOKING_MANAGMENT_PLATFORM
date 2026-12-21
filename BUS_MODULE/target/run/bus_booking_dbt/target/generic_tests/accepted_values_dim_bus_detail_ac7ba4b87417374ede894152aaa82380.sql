
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        BUS_STATUS as value_field,
        count(*) as n_records

    from BUS_BOOKING_DB.BUS_GOLD.dim_bus_details
    group by BUS_STATUS

)

select *
from all_values
where value_field not in (
    'ACTIVE','UNDER MAINTENANCE'
)



  
  
      
    ) dbt_internal_test