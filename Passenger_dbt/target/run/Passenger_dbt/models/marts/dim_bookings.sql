
  
    



create or replace transient  table BUS_BOOKING_DB.PASSENGER_GOLD.dim_bookings
    
    
    
    
    as (


select
    booking_id,
    trip_id,
    passenger_id,
    passenger_name,
    booking_date,
    seat_number,
    ticket_price,
    booking_status,
    payment_id,
    payment_method,
    payment_status,
    updated_at

from BUS_BOOKING_DB.PASSENGER_SILVER.int_passengers
    )
;



  