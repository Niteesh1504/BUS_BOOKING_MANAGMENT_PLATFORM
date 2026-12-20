
  create or replace   view BUS_BOOKING_DB.PASSENGER_SILVER.stg_passengers_revenue
  
  
  
  
  as (
    


select

    trim(booking_id) as booking_id,
    trim(trip_id) as trip_id,
    trim(passenger_id) as passenger_id,
    trim(passenger_name) as passenger_name,
    trim(phone_no) as phone_no,
    email_id,

    try_to_timestamp_ntz(
        to_varchar(booking_date),
        'MM/DD/YYYY HH24:MI'
    ) as booking_date,

    trim(seat_number) as seat_number,

    try_to_decimal(
        to_varchar(ticket_price), 12, 2
    ) as ticket_price,

    trim(booking_status) as booking_status,

    try_to_timestamp_ntz(
        to_varchar(updated_at),
        'MM/DD/YYYY HH24:MI'
    ) as updated_at,

    trim(payment_id) as payment_id,

    try_to_timestamp_ntz(
        to_varchar(payment_date),
        'MM/DD/YYYY HH24:MI'
    ) as payment_date,

    trim(payment_method) as payment_method,
    trim(payment_status) as payment_status,

    source_batch,
    source_file_name,
    source_row_number,
    load_timestamp,
    source_system

from BUS_BOOKING_DB.PASSENGER_BRONZE.passengers_revenue_valid
  );

