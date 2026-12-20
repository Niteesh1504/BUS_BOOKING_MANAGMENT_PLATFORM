
{{
    config(
        materialized='table'
    )
}}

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

from {{ ref('int_passengers') }}
