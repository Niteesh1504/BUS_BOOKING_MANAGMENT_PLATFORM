
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    TRIP_KEY as unique_field,
    count(*) as n_records

from BUS_BOOKING_DB.TRIP_GOLD.dim_trip_details
where TRIP_KEY is not null
group by TRIP_KEY
having count(*) > 1



  
  
      
    ) dbt_internal_test