
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        IS_CURRENT as value_field,
        count(*) as n_records

    from BUS_BOOKING_DB.BUS_GOLD.dim_bus_details
    group by IS_CURRENT

)

select *
from all_values
where value_field not in (
    'Y','N'
)



  
  
      
    ) dbt_internal_test