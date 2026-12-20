-- created_at: 2026-12-20T15:21:04.803551200+00:00
-- finished_at: 2026-12-20T15:21:04.893975200+00:00
-- elapsed: 90ms
-- outcome: success
-- dialect: snowflake
-- node_id: not available
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5baa
-- desc: list_relations_in_parallel
SHOW OBJECTS IN SCHEMA "BUS_BOOKING_DB"."PASSENGER_SILVER" LIMIT 10000;

-- created_at: 2026-12-20T15:21:04.907392100+00:00
-- finished_at: 2026-12-20T15:21:04.991539300+00:00
-- elapsed: 84ms
-- outcome: success
-- dialect: snowflake
-- node_id: not available
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5bae
-- desc: execute adapter call
show terse schemas in database BUS_BOOKING_DB
    limit 10000
/* {"app": "dbt", "connection_name": "", "dbt_version": "2.0.0", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:05.038404600+00:00
-- finished_at: 2026-12-20T15:21:05.499393800+00:00
-- elapsed: 460ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.Passenger_dbt.stg_passengers
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5bb2
-- desc: execute adapter call
create or replace transient  table BUS_BOOKING_DB.PASSENGER_SILVER.stg_passengers
    
    
    
    
    as (


WITH SOURCE_DATA AS (

    SELECT
        TRIM(BOOKING_ID) AS BOOKING_ID,

        TRIM(TRIP_ID) AS TRIP_ID,

        TRIM(PASSENGER_ID) AS PASSENGER_ID,

        INITCAP(TRIM(PASSENGER_NAME)) AS PASSENGER_NAME,
        TRIM(PHONE_NO) AS PHONE_NO,
       
        LOWER(TRIM(EMAIL_ID)) AS EMAIL_ID,

        COALESCE(
            TRY_TO_TIMESTAMP_NTZ(
                TRIM(TO_VARCHAR(BOOKING_DATE)),
                'MM/DD/YYYY HH24:MI'
            ),
            TRY_TO_TIMESTAMP_NTZ(
                TRIM(TO_VARCHAR(BOOKING_DATE))
            )
        ) AS BOOKING_DATE,

        UPPER(TRIM(SEAT_NUMBER)) AS SEAT_NUMBER,

        TRY_TO_DECIMAL(
            TO_VARCHAR(TICKET_PRICE), 12, 2
        ) AS TICKET_PRICE,

        UPPER(TRIM(BOOKING_STATUS)) AS BOOKING_STATUS,

        COALESCE(
            TRY_TO_TIMESTAMP_NTZ(
                TRIM(TO_VARCHAR(UPDATED_AT)),
                'MM/DD/YYYY HH24:MI'
            ),
            TRY_TO_TIMESTAMP_NTZ(
                TRIM(TO_VARCHAR(UPDATED_AT))
            )
        ) AS UPDATED_AT,

        TRIM(PAYMENT_ID) AS PAYMENT_ID,

        COALESCE(
            TRY_TO_TIMESTAMP_NTZ(
                TRIM(TO_VARCHAR(PAYMENT_DATE)),
                'MM/DD/YYYY HH24:MI'
            ),
            TRY_TO_TIMESTAMP_NTZ(
                TRIM(TO_VARCHAR(PAYMENT_DATE))
            )
        ) AS PAYMENT_DATE,

        UPPER(TRIM(PAYMENT_METHOD)) AS PAYMENT_METHOD,

        UPPER(TRIM(PAYMENT_STATUS)) AS PAYMENT_STATUS,

        SOURCE_BATCH,

        SOURCE_FILE_NAME,

        SOURCE_ROW_NUMBER,

        LOAD_TIMESTAMP,

        SOURCE_SYSTEM

    FROM BUS_BOOKING_DB.PASSENGER_BRONZE.passengers_revenue_valid

),

RANKED_DATA AS (

    SELECT *

    FROM SOURCE_DATA

    QUALIFY ROW_NUMBER() OVER (

        PARTITION BY BOOKING_ID, UPDATED_AT

        ORDER BY
            LOAD_TIMESTAMP DESC NULLS LAST,
            SOURCE_ROW_NUMBER DESC NULLS LAST

    ) = 1

),

HISTORY_DATA AS (

    SELECT
        *,

        UPDATED_AT AS VALID_FROM,

        LEAD(UPDATED_AT) OVER (

            PARTITION BY BOOKING_ID

            ORDER BY UPDATED_AT ASC

        ) AS VALID_TO,

        ROW_NUMBER() OVER (

            PARTITION BY BOOKING_ID

            ORDER BY UPDATED_AT DESC

        ) AS CURRENT_RANK

    FROM RANKED_DATA

)

SELECT
    * EXCLUDE (CURRENT_RANK),

    CASE
        WHEN CURRENT_RANK = 1 THEN TRUE
        ELSE FALSE
    END AS IS_CURRENT

FROM HISTORY_DATA
    )

/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.Passenger_dbt.stg_passengers", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:05.519280500+00:00
-- finished_at: 2026-12-20T15:21:05.665362300+00:00
-- elapsed: 146ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.Passenger_dbt.not_null_stg_passengers_ticket_price.d2d0839b54
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5bb6
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select ticket_price
from BUS_BOOKING_DB.PASSENGER_SILVER.stg_passengers
where ticket_price is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.Passenger_dbt.not_null_stg_passengers_ticket_price.d2d0839b54", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:05.669259300+00:00
-- finished_at: 2026-12-20T15:21:05.761900100+00:00
-- elapsed: 92ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.Passenger_dbt.not_null_stg_passengers_passenger_id.01a6cf89ee
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5bba
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select passenger_id
from BUS_BOOKING_DB.PASSENGER_SILVER.stg_passengers
where passenger_id is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.Passenger_dbt.not_null_stg_passengers_passenger_id.01a6cf89ee", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:05.766065800+00:00
-- finished_at: 2026-12-20T15:21:05.901229100+00:00
-- elapsed: 135ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.Passenger_dbt.not_null_stg_passengers_booking_id.4dea3e3ae6
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5bbe
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select booking_id
from BUS_BOOKING_DB.PASSENGER_SILVER.stg_passengers
where booking_id is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.Passenger_dbt.not_null_stg_passengers_booking_id.4dea3e3ae6", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:05.905483800+00:00
-- finished_at: 2026-12-20T15:21:06.014194+00:00
-- elapsed: 108ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.Passenger_dbt.accepted_values_stg_passengers_booking_status__COMPLETED__CANCELLED__PENDING.e0da1e7863
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5bc2
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        booking_status as value_field,
        count(*) as n_records

    from BUS_BOOKING_DB.PASSENGER_SILVER.stg_passengers
    group by booking_status

)

select *
from all_values
where value_field not in (
    'COMPLETED','CANCELLED','PENDING'
)



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.Passenger_dbt.accepted_values_stg_passengers_booking_status__COMPLETED__CANCELLED__PENDING.e0da1e7863", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:05.981142700+00:00
-- finished_at: 2026-12-20T15:21:06.082970100+00:00
-- elapsed: 101ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.Passenger_dbt.not_null_stg_passengers_trip_id.6f720d984f
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5bc6
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select trip_id
from BUS_BOOKING_DB.PASSENGER_SILVER.stg_passengers
where trip_id is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.Passenger_dbt.not_null_stg_passengers_trip_id.6f720d984f", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:06.022276600+00:00
-- finished_at: 2026-12-20T15:21:06.129225600+00:00
-- elapsed: 106ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.Passenger_dbt.not_null_stg_passengers_passenger_name.042f514cc0
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5bca
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select passenger_name
from BUS_BOOKING_DB.PASSENGER_SILVER.stg_passengers
where passenger_name is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.Passenger_dbt.not_null_stg_passengers_passenger_name.042f514cc0", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:06.033343800+00:00
-- finished_at: 2026-12-20T15:21:06.149784500+00:00
-- elapsed: 116ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.Passenger_dbt.accepted_values_stg_passengers_payment_status__SUCCESS__FAILED__PENDING__REFUNDED.3c142d23be
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5bce
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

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



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.Passenger_dbt.accepted_values_stg_passengers_payment_status__SUCCESS__FAILED__PENDING__REFUNDED.3c142d23be", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:06.057365800+00:00
-- finished_at: 2026-12-20T15:21:06.157692800+00:00
-- elapsed: 100ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.Passenger_dbt.not_null_stg_passengers_email_id.68cd771f9c
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5bd2
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select email_id
from BUS_BOOKING_DB.PASSENGER_SILVER.stg_passengers
where email_id is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.Passenger_dbt.not_null_stg_passengers_email_id.68cd771f9c", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:06.161425300+00:00
-- finished_at: 2026-12-20T15:21:06.359246200+00:00
-- elapsed: 197ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.Passenger_dbt.int_passengers
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5bd6
-- desc: execute adapter call
create or replace  temporary view BUS_BOOKING_DB.PASSENGER_SILVER.int_passengers__dbt_tmp
  
  
  
  
  as (
    


WITH SOURCE_DATA AS (

    SELECT *
    FROM BUS_BOOKING_DB.PASSENGER_SILVER.stg_passengers

),

NEW_OR_CHANGED_RECORDS AS (

    SELECT *
    FROM SOURCE_DATA

    

    WHERE LOAD_TIMESTAMP >= (
        SELECT COALESCE(
            DATEADD(
                HOUR,
                -24,
                MAX(LOAD_TIMESTAMP)
            ),
            '1900-01-01'::TIMESTAMP_NTZ
        )
        FROM BUS_BOOKING_DB.PASSENGER_SILVER.int_passengers
    )

    

),

LATEST_PASSENGER AS (

    SELECT *
    FROM NEW_OR_CHANGED_RECORDS

    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY BOOKING_ID
        ORDER BY
            UPDATED_AT DESC NULLS LAST,
            LOAD_TIMESTAMP DESC NULLS LAST,
            SOURCE_ROW_NUMBER DESC NULLS LAST
    ) = 1

)

SELECT
    BOOKING_ID,
    TRIP_ID,
    PASSENGER_ID,
    PASSENGER_NAME,
    PHONE_NO,
    EMAIL_ID,
    BOOKING_DATE,
    SEAT_NUMBER,
    TICKET_PRICE,
    BOOKING_STATUS,
    UPDATED_AT,
    PAYMENT_ID,
    PAYMENT_DATE,
    PAYMENT_METHOD,
    PAYMENT_STATUS,
    SOURCE_BATCH,
    SOURCE_FILE_NAME,
    SOURCE_ROW_NUMBER,
    LOAD_TIMESTAMP,
    SOURCE_SYSTEM

FROM LATEST_PASSENGER
  )
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.Passenger_dbt.int_passengers", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:06.360535300+00:00
-- finished_at: 2026-12-20T15:21:06.449574200+00:00
-- elapsed: 89ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.Passenger_dbt.int_passengers
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5bde
-- desc: execute adapter call
describe table BUS_BOOKING_DB.PASSENGER_SILVER.int_passengers__dbt_tmp
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.Passenger_dbt.int_passengers", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:06.450904100+00:00
-- finished_at: 2026-12-20T15:21:06.530372300+00:00
-- elapsed: 79ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.Passenger_dbt.int_passengers
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5be2
-- desc: execute adapter call
describe table BUS_BOOKING_DB.PASSENGER_SILVER.int_passengers
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.Passenger_dbt.int_passengers", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:06.163071200+00:00
-- finished_at: 2026-12-20T15:21:06.583300900+00:00
-- elapsed: 420ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.Passenger_dbt.int_passenger_history
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5bda
-- desc: execute adapter call
create or replace transient  table BUS_BOOKING_DB.PASSENGER_SILVER.int_passenger_history
    
    
    
    
    as (


WITH STANDARDIZED_DATA AS (

    SELECT *
    FROM BUS_BOOKING_DB.PASSENGER_SILVER.stg_passengers

),

DEDUPLICATED AS (

    SELECT *
    FROM STANDARDIZED_DATA

    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY BOOKING_ID, UPDATED_AT
        ORDER BY
            LOAD_TIMESTAMP DESC NULLS LAST,
            SOURCE_ROW_NUMBER DESC NULLS LAST
    ) = 1

),

PASSENGER_HISTORY AS (

    SELECT

        BOOKING_ID,
        TRIP_ID,
        PASSENGER_ID,
        PASSENGER_NAME,
        PHONE_NO,
        EMAIL_ID,
        BOOKING_DATE,
        SEAT_NUMBER,
        TICKET_PRICE,
        BOOKING_STATUS,
        UPDATED_AT,
        PAYMENT_ID,
        PAYMENT_DATE,
        PAYMENT_METHOD,
        PAYMENT_STATUS,

        SOURCE_BATCH,
        SOURCE_FILE_NAME,
        SOURCE_ROW_NUMBER,
        LOAD_TIMESTAMP,
        SOURCE_SYSTEM,

        UPDATED_AT AS VALID_FROM,

        LEAD(UPDATED_AT) OVER (
            PARTITION BY BOOKING_ID
            ORDER BY UPDATED_AT
        ) AS VALID_TO

    FROM DEDUPLICATED

)

SELECT

    ROW_NUMBER() OVER (
        ORDER BY BOOKING_ID, UPDATED_AT
    ) AS BOOKING_KEY,

    BOOKING_ID,
    TRIP_ID,
    PASSENGER_ID,
    PASSENGER_NAME,
    PHONE_NO,
    EMAIL_ID,
    BOOKING_DATE,
    SEAT_NUMBER,
    TICKET_PRICE,
    BOOKING_STATUS,
    UPDATED_AT,
    PAYMENT_ID,
    PAYMENT_DATE,
    PAYMENT_METHOD,
    PAYMENT_STATUS,

    SOURCE_BATCH,
    SOURCE_FILE_NAME,
    SOURCE_ROW_NUMBER,
    LOAD_TIMESTAMP,
    SOURCE_SYSTEM,

    VALID_FROM,
    VALID_TO,

    CASE
        WHEN VALID_TO IS NULL THEN 'Y'
        ELSE 'N'
    END AS IS_CURRENT

FROM PASSENGER_HISTORY
    )

/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.Passenger_dbt.int_passenger_history", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:06.531983500+00:00
-- finished_at: 2026-12-20T15:21:06.611341900+00:00
-- elapsed: 79ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.Passenger_dbt.int_passengers
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5be6
-- desc: execute adapter call
describe table BUS_BOOKING_DB.PASSENGER_SILVER.int_passengers__dbt_tmp
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.Passenger_dbt.int_passengers", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:06.612517+00:00
-- finished_at: 2026-12-20T15:21:06.690438300+00:00
-- elapsed: 77ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.Passenger_dbt.int_passengers
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5bf6
-- desc: execute adapter call
describe table "BUS_BOOKING_DB"."PASSENGER_SILVER"."INT_PASSENGERS"
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.Passenger_dbt.int_passengers", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:06.593995300+00:00
-- finished_at: 2026-12-20T15:21:06.736259800+00:00
-- elapsed: 142ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.Passenger_dbt.not_null_int_passenger_history_booking_id.86a799ccf5
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5bee
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select booking_id
from BUS_BOOKING_DB.PASSENGER_SILVER.int_passenger_history
where booking_id is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.Passenger_dbt.not_null_int_passenger_history_booking_id.86a799ccf5", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:06.593322300+00:00
-- finished_at: 2026-12-20T15:21:06.737041900+00:00
-- elapsed: 143ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.Passenger_dbt.not_null_int_passenger_history_valid_from.a13f1344c0
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5bea
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select valid_from
from BUS_BOOKING_DB.PASSENGER_SILVER.int_passenger_history
where valid_from is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.Passenger_dbt.not_null_int_passenger_history_valid_from.a13f1344c0", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:06.594049500+00:00
-- finished_at: 2026-12-20T15:21:06.737040800+00:00
-- elapsed: 142ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.Passenger_dbt.not_null_int_passenger_history_is_current.867a89644d
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5bf2
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select is_current
from BUS_BOOKING_DB.PASSENGER_SILVER.int_passenger_history
where is_current is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.Passenger_dbt.not_null_int_passenger_history_is_current.867a89644d", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:06.697519300+00:00
-- finished_at: 2026-12-20T15:21:06.790689100+00:00
-- elapsed: 93ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.Passenger_dbt.int_passengers
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5bfa
-- desc: execute adapter call
-- back compat for old kwarg name
  
  begin
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.Passenger_dbt.int_passengers", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:06.790812300+00:00
-- finished_at: 2026-12-20T15:21:07.141832900+00:00
-- elapsed: 351ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.Passenger_dbt.int_passengers
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5bfe
-- desc: execute adapter call

    
        
            
            
            
            
        
    

    

    merge into BUS_BOOKING_DB.PASSENGER_SILVER.int_passengers as DBT_INTERNAL_DEST
        using BUS_BOOKING_DB.PASSENGER_SILVER.int_passengers__dbt_tmp as DBT_INTERNAL_SOURCE
        on ((DBT_INTERNAL_SOURCE.BOOKING_ID = DBT_INTERNAL_DEST.BOOKING_ID))

    
    when matched then update set
        "BOOKING_ID" = DBT_INTERNAL_SOURCE."BOOKING_ID","TRIP_ID" = DBT_INTERNAL_SOURCE."TRIP_ID","PASSENGER_ID" = DBT_INTERNAL_SOURCE."PASSENGER_ID","PASSENGER_NAME" = DBT_INTERNAL_SOURCE."PASSENGER_NAME","PHONE_NO" = DBT_INTERNAL_SOURCE."PHONE_NO","EMAIL_ID" = DBT_INTERNAL_SOURCE."EMAIL_ID","BOOKING_DATE" = DBT_INTERNAL_SOURCE."BOOKING_DATE","SEAT_NUMBER" = DBT_INTERNAL_SOURCE."SEAT_NUMBER","TICKET_PRICE" = DBT_INTERNAL_SOURCE."TICKET_PRICE","BOOKING_STATUS" = DBT_INTERNAL_SOURCE."BOOKING_STATUS","UPDATED_AT" = DBT_INTERNAL_SOURCE."UPDATED_AT","PAYMENT_ID" = DBT_INTERNAL_SOURCE."PAYMENT_ID","PAYMENT_DATE" = DBT_INTERNAL_SOURCE."PAYMENT_DATE","PAYMENT_METHOD" = DBT_INTERNAL_SOURCE."PAYMENT_METHOD","PAYMENT_STATUS" = DBT_INTERNAL_SOURCE."PAYMENT_STATUS","SOURCE_BATCH" = DBT_INTERNAL_SOURCE."SOURCE_BATCH","SOURCE_FILE_NAME" = DBT_INTERNAL_SOURCE."SOURCE_FILE_NAME","SOURCE_ROW_NUMBER" = DBT_INTERNAL_SOURCE."SOURCE_ROW_NUMBER","LOAD_TIMESTAMP" = DBT_INTERNAL_SOURCE."LOAD_TIMESTAMP","SOURCE_SYSTEM" = DBT_INTERNAL_SOURCE."SOURCE_SYSTEM"
    

    when not matched then insert
        ("BOOKING_ID", "TRIP_ID", "PASSENGER_ID", "PASSENGER_NAME", "PHONE_NO", "EMAIL_ID", "BOOKING_DATE", "SEAT_NUMBER", "TICKET_PRICE", "BOOKING_STATUS", "UPDATED_AT", "PAYMENT_ID", "PAYMENT_DATE", "PAYMENT_METHOD", "PAYMENT_STATUS", "SOURCE_BATCH", "SOURCE_FILE_NAME", "SOURCE_ROW_NUMBER", "LOAD_TIMESTAMP", "SOURCE_SYSTEM")
    values
        ("BOOKING_ID", "TRIP_ID", "PASSENGER_ID", "PASSENGER_NAME", "PHONE_NO", "EMAIL_ID", "BOOKING_DATE", "SEAT_NUMBER", "TICKET_PRICE", "BOOKING_STATUS", "UPDATED_AT", "PAYMENT_ID", "PAYMENT_DATE", "PAYMENT_METHOD", "PAYMENT_STATUS", "SOURCE_BATCH", "SOURCE_FILE_NAME", "SOURCE_ROW_NUMBER", "LOAD_TIMESTAMP", "SOURCE_SYSTEM")


/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.Passenger_dbt.int_passengers", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:07.141968500+00:00
-- finished_at: 2026-12-20T15:21:07.308052300+00:00
-- elapsed: 166ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.Passenger_dbt.int_passengers
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c02
-- desc: execute adapter call

    commit
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.Passenger_dbt.int_passengers", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:07.309270900+00:00
-- finished_at: 2026-12-20T15:21:07.411031300+00:00
-- elapsed: 101ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.Passenger_dbt.int_passengers
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c06
-- desc: execute adapter call
drop view if exists BUS_BOOKING_DB.PASSENGER_SILVER.int_passengers__dbt_tmp cascade
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.Passenger_dbt.int_passengers", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:07.422366400+00:00
-- finished_at: 2026-12-20T15:21:07.552297800+00:00
-- elapsed: 129ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.Passenger_dbt.not_null_int_passengers_booking_id.8ebc5d754c
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c0a
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select booking_id
from BUS_BOOKING_DB.PASSENGER_SILVER.int_passengers
where booking_id is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.Passenger_dbt.not_null_int_passengers_booking_id.8ebc5d754c", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:07.427634100+00:00
-- finished_at: 2026-12-20T15:21:07.558799700+00:00
-- elapsed: 131ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.Passenger_dbt.unique_int_passengers_booking_id.b83b38930b
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c0e
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    booking_id as unique_field,
    count(*) as n_records

from BUS_BOOKING_DB.PASSENGER_SILVER.int_passengers
where booking_id is not null
group by booking_id
having count(*) > 1



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.Passenger_dbt.unique_int_passengers_booking_id.b83b38930b", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:07.564048300+00:00
-- finished_at: 2026-12-20T15:21:07.652046900+00:00
-- elapsed: 87ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.Passenger_dbt.passenger_snapshot
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c1a
-- desc: get_relation > list_relations call
SHOW OBJECTS IN SCHEMA "BUS_BOOKING_DB"."PASSENGER_SNAPSHOTS" LIMIT 10000;

-- created_at: 2026-12-20T15:21:07.561352200+00:00
-- finished_at: 2026-12-20T15:21:07.655233700+00:00
-- elapsed: 93ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.Passenger_dbt.dim_passengers
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c16
-- desc: get_relation > list_relations call
SHOW OBJECTS IN SCHEMA "BUS_BOOKING_DB"."PASSENGER_GOLD" LIMIT 10000;

-- created_at: 2026-12-20T15:21:07.561372300+00:00
-- finished_at: 2026-12-20T15:21:07.655777900+00:00
-- elapsed: 94ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.Passenger_dbt.fact_booking_revenue
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c12
-- desc: get_relation > list_relations call
SHOW OBJECTS IN SCHEMA "BUS_BOOKING_DB"."PASSENGER_GOLD" LIMIT 10000;

-- created_at: 2026-12-20T15:21:07.561377+00:00
-- finished_at: 2026-12-20T15:21:07.656376700+00:00
-- elapsed: 94ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.Passenger_dbt.dim_bookings
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c1e
-- desc: get_relation > list_relations call
SHOW OBJECTS IN SCHEMA "BUS_BOOKING_DB"."PASSENGER_GOLD" LIMIT 10000;

-- created_at: 2026-12-20T15:21:07.658862900+00:00
-- finished_at: 2026-12-20T15:21:07.759898300+00:00
-- elapsed: 101ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.Passenger_dbt.passenger_snapshot
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c26
-- desc: execute adapter call
select * from (
        select TRIP_ID, PASSENGER_ID, PASSENGER_NAME, PHONE_NO, EMAIL_ID, SEAT_NUMBER, TICKET_PRICE, BOOKING_STATUS, PAYMENT_ID, PAYMENT_DATE, PAYMENT_METHOD, PAYMENT_STATUS from (
                



SELECT
    BOOKING_ID,
    TRIP_ID,
    PASSENGER_ID,
    PASSENGER_NAME,
    PHONE_NO,
    EMAIL_ID,
    BOOKING_DATE,
    SEAT_NUMBER,
    TICKET_PRICE,
    BOOKING_STATUS,
    UPDATED_AT,
    PAYMENT_ID,
    PAYMENT_DATE,
    PAYMENT_METHOD,
    PAYMENT_STATUS,
    SOURCE_BATCH,
    SOURCE_FILE_NAME,
    SOURCE_ROW_NUMBER,
    LOAD_TIMESTAMP,
    SOURCE_SYSTEM
FROM BUS_BOOKING_DB.PASSENGER_SILVER.int_passengers


            ) subq
    ) as __dbt_sbq
    where false
    limit 0
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.Passenger_dbt.passenger_snapshot", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:07.764615700+00:00
-- finished_at: 2026-12-20T15:21:07.845044200+00:00
-- elapsed: 80ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.Passenger_dbt.passenger_snapshot
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c32
-- desc: execute adapter call
describe table "BUS_BOOKING_DB"."PASSENGER_SNAPSHOTS"."PASSENGER_SNAPSHOT"
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.Passenger_dbt.passenger_snapshot", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:07.861962200+00:00
-- finished_at: 2026-12-20T15:21:07.940736600+00:00
-- elapsed: 78ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.Passenger_dbt.passenger_snapshot
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c36
-- desc: execute adapter call
describe table "BUS_BOOKING_DB"."PASSENGER_SNAPSHOTS"."PASSENGER_SNAPSHOT"
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.Passenger_dbt.passenger_snapshot", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:07.658980700+00:00
-- finished_at: 2026-12-20T15:21:08.002796500+00:00
-- elapsed: 343ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.Passenger_dbt.dim_bookings
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c2a
-- desc: execute adapter call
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

/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.Passenger_dbt.dim_bookings", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:07.659191300+00:00
-- finished_at: 2026-12-20T15:21:08.014582700+00:00
-- elapsed: 355ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.Passenger_dbt.fact_booking_revenue
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c22
-- desc: execute adapter call
create or replace transient  table BUS_BOOKING_DB.PASSENGER_GOLD.fact_booking_revenue
    
    
    
    
    as (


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

from BUS_BOOKING_DB.PASSENGER_SILVER.int_passengers
    )

/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.Passenger_dbt.fact_booking_revenue", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:07.657999+00:00
-- finished_at: 2026-12-20T15:21:08.057762500+00:00
-- elapsed: 399ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.Passenger_dbt.dim_passengers
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c2e
-- desc: execute adapter call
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

/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.Passenger_dbt.dim_passengers", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:07.946520300+00:00
-- finished_at: 2026-12-20T15:21:08.519466500+00:00
-- elapsed: 572ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.Passenger_dbt.passenger_snapshot
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c3a
-- desc: execute adapter call
create or replace temporary table "BUS_BOOKING_DB"."PASSENGER_SNAPSHOTS"."PASSENGER_SNAPSHOT__dbt_tmp"
as (
    
    
    with snapshot_query as (

        



SELECT
    BOOKING_ID,
    TRIP_ID,
    PASSENGER_ID,
    PASSENGER_NAME,
    PHONE_NO,
    EMAIL_ID,
    BOOKING_DATE,
    SEAT_NUMBER,
    TICKET_PRICE,
    BOOKING_STATUS,
    UPDATED_AT,
    PAYMENT_ID,
    PAYMENT_DATE,
    PAYMENT_METHOD,
    PAYMENT_STATUS,
    SOURCE_BATCH,
    SOURCE_FILE_NAME,
    SOURCE_ROW_NUMBER,
    LOAD_TIMESTAMP,
    SOURCE_SYSTEM
FROM BUS_BOOKING_DB.PASSENGER_SILVER.int_passengers



    ),

    snapshotted_data as (

        select *, 
    
        BOOKING_ID as dbt_unique_key
    

        from "BUS_BOOKING_DB"."PASSENGER_SNAPSHOTS"."PASSENGER_SNAPSHOT"
        where
            
                dbt_valid_to is null
            

    ),

    insertions_source_data as (

        select *, 
    
        BOOKING_ID as dbt_unique_key
    
,
            to_timestamp_ntz(convert_timezone('UTC', current_timestamp())) as dbt_updated_at,
            to_timestamp_ntz(convert_timezone('UTC', current_timestamp())) as dbt_valid_from,
            
  
  coalesce(nullif(to_timestamp_ntz(convert_timezone('UTC', current_timestamp())), to_timestamp_ntz(convert_timezone('UTC', current_timestamp()))), null)
  as dbt_valid_to
,
            md5(coalesce(cast(BOOKING_ID as varchar ), '')
         || '|' || coalesce(cast(to_timestamp_ntz(convert_timezone('UTC', current_timestamp())) as varchar ), '')
        ) as dbt_scd_id

        from snapshot_query
    ),

    updates_source_data as (

        select *, 
    
        BOOKING_ID as dbt_unique_key
    
,
            to_timestamp_ntz(convert_timezone('UTC', current_timestamp())) as dbt_updated_at,
            to_timestamp_ntz(convert_timezone('UTC', current_timestamp())) as dbt_valid_from,
            to_timestamp_ntz(convert_timezone('UTC', current_timestamp())) as dbt_valid_to

        from snapshot_query
    ),

    insertions as (

        select
            'insert' as dbt_change_type,
            source_data.*

        from insertions_source_data as source_data
        left outer join snapshotted_data
            on 
    
        snapshotted_data.dbt_unique_key = source_data.dbt_unique_key
    

            where 
    
        snapshotted_data.dbt_unique_key is null
    

            or (
    
        snapshotted_data.dbt_unique_key is not null
    
 and (
               (snapshotted_data."TRIP_ID" != source_data."TRIP_ID"
        or
        (
            ((snapshotted_data."TRIP_ID" is null) and not (source_data."TRIP_ID" is null))
            or
            ((not snapshotted_data."TRIP_ID" is null) and (source_data."TRIP_ID" is null))
        ) or snapshotted_data."PASSENGER_ID" != source_data."PASSENGER_ID"
        or
        (
            ((snapshotted_data."PASSENGER_ID" is null) and not (source_data."PASSENGER_ID" is null))
            or
            ((not snapshotted_data."PASSENGER_ID" is null) and (source_data."PASSENGER_ID" is null))
        ) or snapshotted_data."PASSENGER_NAME" != source_data."PASSENGER_NAME"
        or
        (
            ((snapshotted_data."PASSENGER_NAME" is null) and not (source_data."PASSENGER_NAME" is null))
            or
            ((not snapshotted_data."PASSENGER_NAME" is null) and (source_data."PASSENGER_NAME" is null))
        ) or snapshotted_data."PHONE_NO" != source_data."PHONE_NO"
        or
        (
            ((snapshotted_data."PHONE_NO" is null) and not (source_data."PHONE_NO" is null))
            or
            ((not snapshotted_data."PHONE_NO" is null) and (source_data."PHONE_NO" is null))
        ) or snapshotted_data."EMAIL_ID" != source_data."EMAIL_ID"
        or
        (
            ((snapshotted_data."EMAIL_ID" is null) and not (source_data."EMAIL_ID" is null))
            or
            ((not snapshotted_data."EMAIL_ID" is null) and (source_data."EMAIL_ID" is null))
        ) or snapshotted_data."SEAT_NUMBER" != source_data."SEAT_NUMBER"
        or
        (
            ((snapshotted_data."SEAT_NUMBER" is null) and not (source_data."SEAT_NUMBER" is null))
            or
            ((not snapshotted_data."SEAT_NUMBER" is null) and (source_data."SEAT_NUMBER" is null))
        ) or snapshotted_data."TICKET_PRICE" != source_data."TICKET_PRICE"
        or
        (
            ((snapshotted_data."TICKET_PRICE" is null) and not (source_data."TICKET_PRICE" is null))
            or
            ((not snapshotted_data."TICKET_PRICE" is null) and (source_data."TICKET_PRICE" is null))
        ) or snapshotted_data."BOOKING_STATUS" != source_data."BOOKING_STATUS"
        or
        (
            ((snapshotted_data."BOOKING_STATUS" is null) and not (source_data."BOOKING_STATUS" is null))
            or
            ((not snapshotted_data."BOOKING_STATUS" is null) and (source_data."BOOKING_STATUS" is null))
        ) or snapshotted_data."PAYMENT_ID" != source_data."PAYMENT_ID"
        or
        (
            ((snapshotted_data."PAYMENT_ID" is null) and not (source_data."PAYMENT_ID" is null))
            or
            ((not snapshotted_data."PAYMENT_ID" is null) and (source_data."PAYMENT_ID" is null))
        ) or snapshotted_data."PAYMENT_DATE" != source_data."PAYMENT_DATE"
        or
        (
            ((snapshotted_data."PAYMENT_DATE" is null) and not (source_data."PAYMENT_DATE" is null))
            or
            ((not snapshotted_data."PAYMENT_DATE" is null) and (source_data."PAYMENT_DATE" is null))
        ) or snapshotted_data."PAYMENT_METHOD" != source_data."PAYMENT_METHOD"
        or
        (
            ((snapshotted_data."PAYMENT_METHOD" is null) and not (source_data."PAYMENT_METHOD" is null))
            or
            ((not snapshotted_data."PAYMENT_METHOD" is null) and (source_data."PAYMENT_METHOD" is null))
        ) or snapshotted_data."PAYMENT_STATUS" != source_data."PAYMENT_STATUS"
        or
        (
            ((snapshotted_data."PAYMENT_STATUS" is null) and not (source_data."PAYMENT_STATUS" is null))
            or
            ((not snapshotted_data."PAYMENT_STATUS" is null) and (source_data."PAYMENT_STATUS" is null))
        ))
            )

        )

    ),

    updates as (

        select
            'update' as dbt_change_type,
            source_data.*,
            snapshotted_data.dbt_scd_id

        from updates_source_data as source_data
        join snapshotted_data
            on 
    
        snapshotted_data.dbt_unique_key = source_data.dbt_unique_key
    

        where (
            (snapshotted_data."TRIP_ID" != source_data."TRIP_ID"
        or
        (
            ((snapshotted_data."TRIP_ID" is null) and not (source_data."TRIP_ID" is null))
            or
            ((not snapshotted_data."TRIP_ID" is null) and (source_data."TRIP_ID" is null))
        ) or snapshotted_data."PASSENGER_ID" != source_data."PASSENGER_ID"
        or
        (
            ((snapshotted_data."PASSENGER_ID" is null) and not (source_data."PASSENGER_ID" is null))
            or
            ((not snapshotted_data."PASSENGER_ID" is null) and (source_data."PASSENGER_ID" is null))
        ) or snapshotted_data."PASSENGER_NAME" != source_data."PASSENGER_NAME"
        or
        (
            ((snapshotted_data."PASSENGER_NAME" is null) and not (source_data."PASSENGER_NAME" is null))
            or
            ((not snapshotted_data."PASSENGER_NAME" is null) and (source_data."PASSENGER_NAME" is null))
        ) or snapshotted_data."PHONE_NO" != source_data."PHONE_NO"
        or
        (
            ((snapshotted_data."PHONE_NO" is null) and not (source_data."PHONE_NO" is null))
            or
            ((not snapshotted_data."PHONE_NO" is null) and (source_data."PHONE_NO" is null))
        ) or snapshotted_data."EMAIL_ID" != source_data."EMAIL_ID"
        or
        (
            ((snapshotted_data."EMAIL_ID" is null) and not (source_data."EMAIL_ID" is null))
            or
            ((not snapshotted_data."EMAIL_ID" is null) and (source_data."EMAIL_ID" is null))
        ) or snapshotted_data."SEAT_NUMBER" != source_data."SEAT_NUMBER"
        or
        (
            ((snapshotted_data."SEAT_NUMBER" is null) and not (source_data."SEAT_NUMBER" is null))
            or
            ((not snapshotted_data."SEAT_NUMBER" is null) and (source_data."SEAT_NUMBER" is null))
        ) or snapshotted_data."TICKET_PRICE" != source_data."TICKET_PRICE"
        or
        (
            ((snapshotted_data."TICKET_PRICE" is null) and not (source_data."TICKET_PRICE" is null))
            or
            ((not snapshotted_data."TICKET_PRICE" is null) and (source_data."TICKET_PRICE" is null))
        ) or snapshotted_data."BOOKING_STATUS" != source_data."BOOKING_STATUS"
        or
        (
            ((snapshotted_data."BOOKING_STATUS" is null) and not (source_data."BOOKING_STATUS" is null))
            or
            ((not snapshotted_data."BOOKING_STATUS" is null) and (source_data."BOOKING_STATUS" is null))
        ) or snapshotted_data."PAYMENT_ID" != source_data."PAYMENT_ID"
        or
        (
            ((snapshotted_data."PAYMENT_ID" is null) and not (source_data."PAYMENT_ID" is null))
            or
            ((not snapshotted_data."PAYMENT_ID" is null) and (source_data."PAYMENT_ID" is null))
        ) or snapshotted_data."PAYMENT_DATE" != source_data."PAYMENT_DATE"
        or
        (
            ((snapshotted_data."PAYMENT_DATE" is null) and not (source_data."PAYMENT_DATE" is null))
            or
            ((not snapshotted_data."PAYMENT_DATE" is null) and (source_data."PAYMENT_DATE" is null))
        ) or snapshotted_data."PAYMENT_METHOD" != source_data."PAYMENT_METHOD"
        or
        (
            ((snapshotted_data."PAYMENT_METHOD" is null) and not (source_data."PAYMENT_METHOD" is null))
            or
            ((not snapshotted_data."PAYMENT_METHOD" is null) and (source_data."PAYMENT_METHOD" is null))
        ) or snapshotted_data."PAYMENT_STATUS" != source_data."PAYMENT_STATUS"
        or
        (
            ((snapshotted_data."PAYMENT_STATUS" is null) and not (source_data."PAYMENT_STATUS" is null))
            or
            ((not snapshotted_data."PAYMENT_STATUS" is null) and (source_data."PAYMENT_STATUS" is null))
        ))
        )
    )

    select * from insertions
    union all
    select * from updates

    )

/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.Passenger_dbt.passenger_snapshot", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:08.523361200+00:00
-- finished_at: 2026-12-20T15:21:08.619354100+00:00
-- elapsed: 95ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.Passenger_dbt.passenger_snapshot
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c3e
-- desc: execute adapter call
describe table "BUS_BOOKING_DB"."PASSENGER_SNAPSHOTS"."PASSENGER_SNAPSHOT__dbt_tmp"
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.Passenger_dbt.passenger_snapshot", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:08.622573800+00:00
-- finished_at: 2026-12-20T15:21:08.700769500+00:00
-- elapsed: 78ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.Passenger_dbt.passenger_snapshot
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c42
-- desc: execute adapter call
describe table "BUS_BOOKING_DB"."PASSENGER_SNAPSHOTS"."PASSENGER_SNAPSHOT"
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.Passenger_dbt.passenger_snapshot", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:08.704800200+00:00
-- finished_at: 2026-12-20T15:21:08.785095800+00:00
-- elapsed: 80ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.Passenger_dbt.passenger_snapshot
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c46
-- desc: execute adapter call
describe table "BUS_BOOKING_DB"."PASSENGER_SNAPSHOTS"."PASSENGER_SNAPSHOT__dbt_tmp"
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.Passenger_dbt.passenger_snapshot", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:08.789438100+00:00
-- finished_at: 2026-12-20T15:21:08.866670500+00:00
-- elapsed: 77ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.Passenger_dbt.passenger_snapshot
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c4a
-- desc: execute adapter call
describe table "BUS_BOOKING_DB"."PASSENGER_SNAPSHOTS"."PASSENGER_SNAPSHOT"
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.Passenger_dbt.passenger_snapshot", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:08.870728100+00:00
-- finished_at: 2026-12-20T15:21:08.949517200+00:00
-- elapsed: 78ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.Passenger_dbt.passenger_snapshot
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c4e
-- desc: execute adapter call
describe table "BUS_BOOKING_DB"."PASSENGER_SNAPSHOTS"."PASSENGER_SNAPSHOT__dbt_tmp"
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.Passenger_dbt.passenger_snapshot", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:08.965077+00:00
-- finished_at: 2026-12-20T15:21:09.155411900+00:00
-- elapsed: 190ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.Passenger_dbt.passenger_snapshot
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c52
-- desc: get_column_schema_from_query adapter call
select * from (
        
    
    with snapshot_query as (

        



SELECT
    BOOKING_ID,
    TRIP_ID,
    PASSENGER_ID,
    PASSENGER_NAME,
    PHONE_NO,
    EMAIL_ID,
    BOOKING_DATE,
    SEAT_NUMBER,
    TICKET_PRICE,
    BOOKING_STATUS,
    UPDATED_AT,
    PAYMENT_ID,
    PAYMENT_DATE,
    PAYMENT_METHOD,
    PAYMENT_STATUS,
    SOURCE_BATCH,
    SOURCE_FILE_NAME,
    SOURCE_ROW_NUMBER,
    LOAD_TIMESTAMP,
    SOURCE_SYSTEM
FROM BUS_BOOKING_DB.PASSENGER_SILVER.int_passengers



    ),

    snapshotted_data as (

        select *, 
    
        BOOKING_ID as dbt_unique_key
    

        from "BUS_BOOKING_DB"."PASSENGER_SNAPSHOTS"."PASSENGER_SNAPSHOT"
        where
            
                dbt_valid_to is null
            

    ),

    insertions_source_data as (

        select *, 
    
        BOOKING_ID as dbt_unique_key
    
,
            to_timestamp_ntz(convert_timezone('UTC', current_timestamp())) as dbt_updated_at,
            to_timestamp_ntz(convert_timezone('UTC', current_timestamp())) as dbt_valid_from,
            
  
  coalesce(nullif(to_timestamp_ntz(convert_timezone('UTC', current_timestamp())), to_timestamp_ntz(convert_timezone('UTC', current_timestamp()))), null)
  as dbt_valid_to
,
            md5(coalesce(cast(BOOKING_ID as varchar ), '')
         || '|' || coalesce(cast(to_timestamp_ntz(convert_timezone('UTC', current_timestamp())) as varchar ), '')
        ) as dbt_scd_id

        from snapshot_query
    ),

    updates_source_data as (

        select *, 
    
        BOOKING_ID as dbt_unique_key
    
,
            to_timestamp_ntz(convert_timezone('UTC', current_timestamp())) as dbt_updated_at,
            to_timestamp_ntz(convert_timezone('UTC', current_timestamp())) as dbt_valid_from,
            to_timestamp_ntz(convert_timezone('UTC', current_timestamp())) as dbt_valid_to

        from snapshot_query
    ),

    insertions as (

        select
            'insert' as dbt_change_type,
            source_data.*

        from insertions_source_data as source_data
        left outer join snapshotted_data
            on 
    
        snapshotted_data.dbt_unique_key = source_data.dbt_unique_key
    

            where 
    
        snapshotted_data.dbt_unique_key is null
    

            or (
    
        snapshotted_data.dbt_unique_key is not null
    
 and (
               (snapshotted_data."TRIP_ID" != source_data."TRIP_ID"
        or
        (
            ((snapshotted_data."TRIP_ID" is null) and not (source_data."TRIP_ID" is null))
            or
            ((not snapshotted_data."TRIP_ID" is null) and (source_data."TRIP_ID" is null))
        ) or snapshotted_data."PASSENGER_ID" != source_data."PASSENGER_ID"
        or
        (
            ((snapshotted_data."PASSENGER_ID" is null) and not (source_data."PASSENGER_ID" is null))
            or
            ((not snapshotted_data."PASSENGER_ID" is null) and (source_data."PASSENGER_ID" is null))
        ) or snapshotted_data."PASSENGER_NAME" != source_data."PASSENGER_NAME"
        or
        (
            ((snapshotted_data."PASSENGER_NAME" is null) and not (source_data."PASSENGER_NAME" is null))
            or
            ((not snapshotted_data."PASSENGER_NAME" is null) and (source_data."PASSENGER_NAME" is null))
        ) or snapshotted_data."PHONE_NO" != source_data."PHONE_NO"
        or
        (
            ((snapshotted_data."PHONE_NO" is null) and not (source_data."PHONE_NO" is null))
            or
            ((not snapshotted_data."PHONE_NO" is null) and (source_data."PHONE_NO" is null))
        ) or snapshotted_data."EMAIL_ID" != source_data."EMAIL_ID"
        or
        (
            ((snapshotted_data."EMAIL_ID" is null) and not (source_data."EMAIL_ID" is null))
            or
            ((not snapshotted_data."EMAIL_ID" is null) and (source_data."EMAIL_ID" is null))
        ) or snapshotted_data."SEAT_NUMBER" != source_data."SEAT_NUMBER"
        or
        (
            ((snapshotted_data."SEAT_NUMBER" is null) and not (source_data."SEAT_NUMBER" is null))
            or
            ((not snapshotted_data."SEAT_NUMBER" is null) and (source_data."SEAT_NUMBER" is null))
        ) or snapshotted_data."TICKET_PRICE" != source_data."TICKET_PRICE"
        or
        (
            ((snapshotted_data."TICKET_PRICE" is null) and not (source_data."TICKET_PRICE" is null))
            or
            ((not snapshotted_data."TICKET_PRICE" is null) and (source_data."TICKET_PRICE" is null))
        ) or snapshotted_data."BOOKING_STATUS" != source_data."BOOKING_STATUS"
        or
        (
            ((snapshotted_data."BOOKING_STATUS" is null) and not (source_data."BOOKING_STATUS" is null))
            or
            ((not snapshotted_data."BOOKING_STATUS" is null) and (source_data."BOOKING_STATUS" is null))
        ) or snapshotted_data."PAYMENT_ID" != source_data."PAYMENT_ID"
        or
        (
            ((snapshotted_data."PAYMENT_ID" is null) and not (source_data."PAYMENT_ID" is null))
            or
            ((not snapshotted_data."PAYMENT_ID" is null) and (source_data."PAYMENT_ID" is null))
        ) or snapshotted_data."PAYMENT_DATE" != source_data."PAYMENT_DATE"
        or
        (
            ((snapshotted_data."PAYMENT_DATE" is null) and not (source_data."PAYMENT_DATE" is null))
            or
            ((not snapshotted_data."PAYMENT_DATE" is null) and (source_data."PAYMENT_DATE" is null))
        ) or snapshotted_data."PAYMENT_METHOD" != source_data."PAYMENT_METHOD"
        or
        (
            ((snapshotted_data."PAYMENT_METHOD" is null) and not (source_data."PAYMENT_METHOD" is null))
            or
            ((not snapshotted_data."PAYMENT_METHOD" is null) and (source_data."PAYMENT_METHOD" is null))
        ) or snapshotted_data."PAYMENT_STATUS" != source_data."PAYMENT_STATUS"
        or
        (
            ((snapshotted_data."PAYMENT_STATUS" is null) and not (source_data."PAYMENT_STATUS" is null))
            or
            ((not snapshotted_data."PAYMENT_STATUS" is null) and (source_data."PAYMENT_STATUS" is null))
        ))
            )

        )

    ),

    updates as (

        select
            'update' as dbt_change_type,
            source_data.*,
            snapshotted_data.dbt_scd_id

        from updates_source_data as source_data
        join snapshotted_data
            on 
    
        snapshotted_data.dbt_unique_key = source_data.dbt_unique_key
    

        where (
            (snapshotted_data."TRIP_ID" != source_data."TRIP_ID"
        or
        (
            ((snapshotted_data."TRIP_ID" is null) and not (source_data."TRIP_ID" is null))
            or
            ((not snapshotted_data."TRIP_ID" is null) and (source_data."TRIP_ID" is null))
        ) or snapshotted_data."PASSENGER_ID" != source_data."PASSENGER_ID"
        or
        (
            ((snapshotted_data."PASSENGER_ID" is null) and not (source_data."PASSENGER_ID" is null))
            or
            ((not snapshotted_data."PASSENGER_ID" is null) and (source_data."PASSENGER_ID" is null))
        ) or snapshotted_data."PASSENGER_NAME" != source_data."PASSENGER_NAME"
        or
        (
            ((snapshotted_data."PASSENGER_NAME" is null) and not (source_data."PASSENGER_NAME" is null))
            or
            ((not snapshotted_data."PASSENGER_NAME" is null) and (source_data."PASSENGER_NAME" is null))
        ) or snapshotted_data."PHONE_NO" != source_data."PHONE_NO"
        or
        (
            ((snapshotted_data."PHONE_NO" is null) and not (source_data."PHONE_NO" is null))
            or
            ((not snapshotted_data."PHONE_NO" is null) and (source_data."PHONE_NO" is null))
        ) or snapshotted_data."EMAIL_ID" != source_data."EMAIL_ID"
        or
        (
            ((snapshotted_data."EMAIL_ID" is null) and not (source_data."EMAIL_ID" is null))
            or
            ((not snapshotted_data."EMAIL_ID" is null) and (source_data."EMAIL_ID" is null))
        ) or snapshotted_data."SEAT_NUMBER" != source_data."SEAT_NUMBER"
        or
        (
            ((snapshotted_data."SEAT_NUMBER" is null) and not (source_data."SEAT_NUMBER" is null))
            or
            ((not snapshotted_data."SEAT_NUMBER" is null) and (source_data."SEAT_NUMBER" is null))
        ) or snapshotted_data."TICKET_PRICE" != source_data."TICKET_PRICE"
        or
        (
            ((snapshotted_data."TICKET_PRICE" is null) and not (source_data."TICKET_PRICE" is null))
            or
            ((not snapshotted_data."TICKET_PRICE" is null) and (source_data."TICKET_PRICE" is null))
        ) or snapshotted_data."BOOKING_STATUS" != source_data."BOOKING_STATUS"
        or
        (
            ((snapshotted_data."BOOKING_STATUS" is null) and not (source_data."BOOKING_STATUS" is null))
            or
            ((not snapshotted_data."BOOKING_STATUS" is null) and (source_data."BOOKING_STATUS" is null))
        ) or snapshotted_data."PAYMENT_ID" != source_data."PAYMENT_ID"
        or
        (
            ((snapshotted_data."PAYMENT_ID" is null) and not (source_data."PAYMENT_ID" is null))
            or
            ((not snapshotted_data."PAYMENT_ID" is null) and (source_data."PAYMENT_ID" is null))
        ) or snapshotted_data."PAYMENT_DATE" != source_data."PAYMENT_DATE"
        or
        (
            ((snapshotted_data."PAYMENT_DATE" is null) and not (source_data."PAYMENT_DATE" is null))
            or
            ((not snapshotted_data."PAYMENT_DATE" is null) and (source_data."PAYMENT_DATE" is null))
        ) or snapshotted_data."PAYMENT_METHOD" != source_data."PAYMENT_METHOD"
        or
        (
            ((snapshotted_data."PAYMENT_METHOD" is null) and not (source_data."PAYMENT_METHOD" is null))
            or
            ((not snapshotted_data."PAYMENT_METHOD" is null) and (source_data."PAYMENT_METHOD" is null))
        ) or snapshotted_data."PAYMENT_STATUS" != source_data."PAYMENT_STATUS"
        or
        (
            ((snapshotted_data."PAYMENT_STATUS" is null) and not (source_data."PAYMENT_STATUS" is null))
            or
            ((not snapshotted_data."PAYMENT_STATUS" is null) and (source_data."PAYMENT_STATUS" is null))
        ))
        )
    )

    select * from insertions
    union all
    select * from updates

    ) as __dbt_sbq
    where false
    limit 0
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.Passenger_dbt.passenger_snapshot", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:09.160219200+00:00
-- finished_at: 2026-12-20T15:21:09.238023600+00:00
-- elapsed: 77ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.Passenger_dbt.passenger_snapshot
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c56
-- desc: get_column_schema_from_query adapter call
select * from (
        select to_timestamp_ntz(convert_timezone('UTC', current_timestamp())) as dbt_snapshot_time
    ) as __dbt_sbq
    where false
    limit 0
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.Passenger_dbt.passenger_snapshot", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:09.242851100+00:00
-- finished_at: 2026-12-20T15:21:09.335169900+00:00
-- elapsed: 92ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.Passenger_dbt.passenger_snapshot
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c5a
-- desc: execute adapter call
begin
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.Passenger_dbt.passenger_snapshot", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:09.335286200+00:00
-- finished_at: 2026-12-20T15:21:09.723617700+00:00
-- elapsed: 388ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.Passenger_dbt.passenger_snapshot
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c5e
-- desc: execute adapter call

    merge into "BUS_BOOKING_DB"."PASSENGER_SNAPSHOTS"."PASSENGER_SNAPSHOT" as DBT_INTERNAL_DEST
    using "BUS_BOOKING_DB"."PASSENGER_SNAPSHOTS"."PASSENGER_SNAPSHOT__dbt_tmp" as DBT_INTERNAL_SOURCE
    on DBT_INTERNAL_SOURCE.dbt_scd_id = DBT_INTERNAL_DEST.dbt_scd_id

    when matched
     
       and DBT_INTERNAL_DEST.dbt_valid_to is null
     
     and DBT_INTERNAL_SOURCE.dbt_change_type in ('update', 'delete')
        then update
        set dbt_valid_to = DBT_INTERNAL_SOURCE.dbt_valid_to

    when not matched
     and DBT_INTERNAL_SOURCE.dbt_change_type = 'insert'
        then insert ("BOOKING_ID", "TRIP_ID", "PASSENGER_ID", "PASSENGER_NAME", "PHONE_NO", "EMAIL_ID", "BOOKING_DATE", "SEAT_NUMBER", "TICKET_PRICE", "BOOKING_STATUS", "UPDATED_AT", "PAYMENT_ID", "PAYMENT_DATE", "PAYMENT_METHOD", "PAYMENT_STATUS", "SOURCE_BATCH", "SOURCE_FILE_NAME", "SOURCE_ROW_NUMBER", "LOAD_TIMESTAMP", "SOURCE_SYSTEM", "DBT_UPDATED_AT", "DBT_VALID_FROM", "DBT_VALID_TO", "DBT_SCD_ID")
        values ("BOOKING_ID", "TRIP_ID", "PASSENGER_ID", "PASSENGER_NAME", "PHONE_NO", "EMAIL_ID", "BOOKING_DATE", "SEAT_NUMBER", "TICKET_PRICE", "BOOKING_STATUS", "UPDATED_AT", "PAYMENT_ID", "PAYMENT_DATE", "PAYMENT_METHOD", "PAYMENT_STATUS", "SOURCE_BATCH", "SOURCE_FILE_NAME", "SOURCE_ROW_NUMBER", "LOAD_TIMESTAMP", "SOURCE_SYSTEM", "DBT_UPDATED_AT", "DBT_VALID_FROM", "DBT_VALID_TO", "DBT_SCD_ID")


/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.Passenger_dbt.passenger_snapshot", "profile_name": "Passenger_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T15:21:09.723734300+00:00
-- finished_at: 2026-12-20T15:21:09.890513400+00:00
-- elapsed: 166ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.Passenger_dbt.passenger_snapshot
-- query_id: 01c932f9-0001-8d7d-0000-39a1000f5c62
-- desc: execute adapter call

    commit
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.Passenger_dbt.passenger_snapshot", "profile_name": "Passenger_profile", "target_name": "dev"} */;

