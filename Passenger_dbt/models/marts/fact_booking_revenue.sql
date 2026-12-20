
{{
    config(
        materialized='table'
    )
}}

select

    booking_id,

    trip_id,

    passenger_id,

    booking_date,

    ticket_price,

    booking_status,

    payment_id,

    payment_date,

    payment_method,

    payment_status,

    case
        when booking_status = 'COMPLETED'
         and payment_status = 'SUCCESS'
        then ticket_price
        else 0
    end as recognized_revenue,

    case
        when payment_status = 'SUCCESS'
        then ticket_price
        else 0
    end as successful_payment_amount

from {{ ref('int_passengers') }}
