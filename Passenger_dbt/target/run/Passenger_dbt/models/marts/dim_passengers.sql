
  
    



create or replace transient  table BUS_BOOKING_DB.PASSENGER_GOLD.dim_passengers
    
    
    
    
    as (


select

    passenger_id,
    passenger_name,
    phone_no,
    email_id,

    count(booking_id) as total_bookings,

    sum(
        case
            when booking_status = 'COMPLETED' then 1
            else 0
        end
    ) as completed_bookings,

    sum(
        case
            when booking_status = 'CANCELLED' then 1
            else 0
        end
    ) as cancelled_bookings

from BUS_BOOKING_DB.PASSENGER_SILVER.int_passengers

group by
    passenger_id,
    passenger_name,
    phone_no,
    email_id
    )
;



  