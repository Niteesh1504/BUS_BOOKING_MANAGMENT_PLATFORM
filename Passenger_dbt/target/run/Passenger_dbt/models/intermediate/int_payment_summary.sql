
  create or replace   view BUS_BOOKING_DB.PASSENGER_INTERMEDIATE.int_payment_summary
  
  
  
  
  as (
    


select

    payment_method,
    payment_status,

    count(distinct payment_id) as total_payments,

    sum(ticket_price) as total_payment_value,

    sum(
        case
            when payment_status = 'SUCCESS'
            then ticket_price
            else 0
        end
    ) as successful_payment_value,

    sum(
        case
            when payment_status = 'FAILED'
            then 1
            else 0
        end
    ) as failed_payment_count,

    sum(
        case
            when payment_status = 'SUCCESS'
            then 1
            else 0
        end
    ) as successful_payment_count

from BUS_BOOKING_DB.PASSENGER_SILVER.silver_passenger_bookings

group by
    payment_method,
    payment_status
  );

