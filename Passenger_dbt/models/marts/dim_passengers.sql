
{{
    config(
        materialized='table'
    )
}}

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

from {{ ref('int_passengers') }}

group by
    passenger_id,
    passenger_name,
    phone_no,
    email_id
