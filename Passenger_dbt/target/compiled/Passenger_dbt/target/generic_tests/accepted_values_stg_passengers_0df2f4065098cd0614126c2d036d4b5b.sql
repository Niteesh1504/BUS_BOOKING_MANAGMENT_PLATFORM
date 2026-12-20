
    
    

with all_values as (

    select
        payment_status as value_field,
        count(*) as n_records

    from BUS_BOOKING_DB.PASSENGER_SILVER.stg_passengers
    group by payment_status

)

select *
from all_values
where value_field not in (
    'SUCCESS','FAILED','PENDING','REFUNDED'
)


