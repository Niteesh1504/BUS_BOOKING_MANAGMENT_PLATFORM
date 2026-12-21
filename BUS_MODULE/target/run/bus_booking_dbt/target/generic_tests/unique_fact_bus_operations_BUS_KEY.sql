
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    BUS_KEY as unique_field,
    count(*) as n_records

from BUS_BOOKING_DB.BUS_GOLD.fact_bus_operations
where BUS_KEY is not null
group by BUS_KEY
having count(*) > 1



  
  
      
    ) dbt_internal_test