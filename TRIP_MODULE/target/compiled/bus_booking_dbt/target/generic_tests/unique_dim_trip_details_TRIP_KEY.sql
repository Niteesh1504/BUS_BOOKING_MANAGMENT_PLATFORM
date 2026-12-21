
    
    

select
    TRIP_KEY as unique_field,
    count(*) as n_records

from BUS_BOOKING_DB.TRIP_GOLD.dim_trip_details
where TRIP_KEY is not null
group by TRIP_KEY
having count(*) > 1


