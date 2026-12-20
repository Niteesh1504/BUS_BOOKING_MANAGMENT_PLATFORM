
    
    

select
    MAINTENANCE_ID as unique_field,
    count(*) as n_records

from BUS_BOOKING_DB.MAINTENANCE_DBT_DEV.int_maintenance
where MAINTENANCE_ID is not null
group by MAINTENANCE_ID
having count(*) > 1


