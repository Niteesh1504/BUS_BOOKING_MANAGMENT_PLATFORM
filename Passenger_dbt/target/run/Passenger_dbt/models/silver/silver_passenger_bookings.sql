
  create or replace   view BUS_BOOKING_DB.PASSENGER_SILVER.silver_passenger_bookings
  
  
  
  
  as (
    


with source_data as (

    select

        booking_id,
        trip_id,
        passenger_id,

        initcap(trim(passenger_name)) as passenger_name,

        phone_no,
        email_id,
        booking_date,

        upper(trim(seat_number)) as seat_number,

        ticket_price,

        upper(trim(booking_status)) as booking_status,

        updated_at,
        payment_id,
        payment_date,

        upper(trim(payment_method)) as payment_method,

        upper(trim(payment_status)) as payment_status,

        source_batch,
        source_file_name,
        source_row_number,
        load_timestamp,
        source_system

    from BUS_BOOKING_DB.PASSENGER_SILVER.stg_passengers_revenue

),

deduplicated as (

    select *

    from source_data

    qualify row_number() over (

        partition by booking_id

        order by
            updated_at desc nulls last,
            load_timestamp desc nulls last,
            source_row_number desc nulls last

    ) = 1

)

select *

from deduplicated
  );

