
    
    

select
    booking_id as unique_field,
    count(*) as n_records

from BUS_BOOKING_DB.PASSENGER_SILVER.int_passengers
where booking_id is not null
group by booking_id
having count(*) > 1


