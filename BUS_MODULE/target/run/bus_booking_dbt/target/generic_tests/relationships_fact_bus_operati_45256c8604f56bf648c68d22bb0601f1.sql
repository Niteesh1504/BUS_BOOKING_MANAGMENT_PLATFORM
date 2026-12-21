
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with child as (
    select BUS_KEY as from_field
    from BUS_BOOKING_DB.BUS_GOLD.fact_bus_operations
    where BUS_KEY is not null
),

parent as (
    select BUS_KEY as to_field
    from BUS_BOOKING_DB.BUS_GOLD.dim_bus_details
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null



  
  
      
    ) dbt_internal_test