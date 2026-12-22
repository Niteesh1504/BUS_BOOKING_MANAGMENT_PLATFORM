-- created_at: 2026-12-22T11:04:09.995001600+00:00
-- finished_at: 2026-12-22T11:04:10.169140+00:00
-- elapsed: 174ms
-- outcome: success
-- dialect: snowflake
-- node_id: not available
-- query_id: 01c93d39-000e-4842-0003-631e001b7bca
-- desc: list_relations_in_parallel
SHOW OBJECTS IN SCHEMA "BUS_BOOKING_DB"."TRIP_SILVER" LIMIT 10000;

-- created_at: 2026-12-22T11:04:10.185077300+00:00
-- finished_at: 2026-12-22T11:04:10.331263+00:00
-- elapsed: 146ms
-- outcome: success
-- dialect: snowflake
-- node_id: not available
-- query_id: 01c93d39-000e-4841-0003-631e001b860a
-- desc: execute adapter call
show terse schemas in database BUS_BOOKING_DB
    limit 10000
/* {"app": "dbt", "connection_name": "", "dbt_version": "2.0.0", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:10.812020800+00:00
-- finished_at: 2026-12-22T11:04:11.396420300+00:00
-- elapsed: 584ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.bus_booking_dbt.source_not_null_trip_bronze_TRIP_DETAILS_CLEAN_TRIP_ID.917f6b6ffd
-- query_id: 01c93d39-000e-49a2-0003-631e001ba286
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select TRIP_ID
from BUS_BOOKING_DB.TRIP_BRONZE.TRIP_DETAILS_CLEAN
where TRIP_ID is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.bus_booking_dbt.source_not_null_trip_bronze_TRIP_DETAILS_CLEAN_TRIP_ID.917f6b6ffd", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:11.402995600+00:00
-- finished_at: 2026-12-22T11:04:11.732344800+00:00
-- elapsed: 329ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.bus_booking_dbt.stg_trip_details
-- query_id: 01c93d39-000e-4841-0003-631e001b8616
-- desc: execute adapter call
create or replace   view BUS_BOOKING_DB.TRIP_SILVER.stg_trip_details
  
  
  
  
  as (
    

WITH SOURCE_DATA AS (

    SELECT *
    FROM BUS_BOOKING_DB.TRIP_BRONZE.TRIP_DETAILS_CLEAN

),

STANDARDIZED AS (

    SELECT
        TRIM(TRIP_ID) AS TRIP_ID,
        TRIM(BUS_ID) AS BUS_ID,
        TRIM(ROUTE_ID) AS ROUTE_ID,

        

    UPPER(TRIM(SOURCE_CITY))

 AS SOURCE_CITY,
        

    UPPER(TRIM(DESTINATION_CITY))

 AS DESTINATION_CITY,

        DISTANCE_KM,
        SCHEDULED_DEPARTURE,
        SCHEDULED_ARRIVAL,

        ACTUAL_DEPARTURE,
        ACTUAL_ARRIVAL,

        

    UPPER(TRIM(TRIP_STATUS))

 AS TRIP_STATUS,

        UPDATED_AT,

        SOURCE_BATCH,
        SOURCE_FILE_NAME,
        SOURCE_ROW_NUMBER,
        LOAD_TIMESTAMP,
        SOURCE_SYSTEM

    FROM SOURCE_DATA

),

DEDUPLICATED AS (

    SELECT *

    FROM STANDARDIZED

    QUALIFY ROW_NUMBER() OVER (

        PARTITION BY
            TRIP_ID,
            BUS_ID,
            ROUTE_ID,
            SOURCE_CITY,
            DESTINATION_CITY,
            DISTANCE_KM,
            SCHEDULED_DEPARTURE,
            SCHEDULED_ARRIVAL,
            ACTUAL_DEPARTURE,
            ACTUAL_ARRIVAL,
            TRIP_STATUS,
            UPDATED_AT

        ORDER BY
            LOAD_TIMESTAMP DESC,
            SOURCE_FILE_NAME DESC,
            SOURCE_ROW_NUMBER DESC

    ) = 1

)

SELECT *
FROM DEDUPLICATED
  )
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.bus_booking_dbt.stg_trip_details", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:11.748788400+00:00
-- finished_at: 2026-12-22T11:04:11.993351900+00:00
-- elapsed: 244ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.bus_booking_dbt.int_trip_details
-- query_id: 01c93d39-000e-4842-0003-631e001b7bda
-- desc: execute adapter call
create or replace  temporary view BUS_BOOKING_DB.TRIP_SILVER.int_trip_details__dbt_tmp
  
  
  
  
  as (
    

WITH SOURCE_DATA AS (

    SELECT *
    FROM BUS_BOOKING_DB.TRIP_SILVER.stg_trip_details

),

NEW_OR_CHANGED_RECORDS AS (

    SELECT *
    FROM SOURCE_DATA

    

    WHERE LOAD_TIMESTAMP > (
        SELECT COALESCE(
            MAX(LOAD_TIMESTAMP),
            '1900-01-01'::TIMESTAMP_LTZ
        )
        FROM BUS_BOOKING_DB.TRIP_SILVER.int_trip_details
    )

    

),

LATEST_TRIP AS (

    SELECT *
    FROM NEW_OR_CHANGED_RECORDS

    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY TRIP_ID
        ORDER BY
            UPDATED_AT DESC,
            LOAD_TIMESTAMP DESC,
            SOURCE_ROW_NUMBER DESC
    ) = 1

)

SELECT
    TRIP_ID,
    BUS_ID,
    ROUTE_ID,
    SOURCE_CITY,
    DESTINATION_CITY,
    DISTANCE_KM,
    SCHEDULED_DEPARTURE,
    SCHEDULED_ARRIVAL,
    ACTUAL_DEPARTURE,
    ACTUAL_ARRIVAL,
    TRIP_STATUS,
    UPDATED_AT,
    SOURCE_BATCH,
    SOURCE_FILE_NAME,
    SOURCE_ROW_NUMBER,
    LOAD_TIMESTAMP,
    SOURCE_SYSTEM

FROM LATEST_TRIP
  )
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.bus_booking_dbt.int_trip_details", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:11.995203900+00:00
-- finished_at: 2026-12-22T11:04:12.207899600+00:00
-- elapsed: 212ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.bus_booking_dbt.int_trip_details
-- query_id: 01c93d39-000e-4841-0003-631e001b861a
-- desc: execute adapter call
describe table BUS_BOOKING_DB.TRIP_SILVER.int_trip_details__dbt_tmp
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.bus_booking_dbt.int_trip_details", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:12.209284+00:00
-- finished_at: 2026-12-22T11:04:12.597124500+00:00
-- elapsed: 387ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.bus_booking_dbt.int_trip_details
-- query_id: 01c93d39-000e-49a2-0003-631e001ba28e
-- desc: execute adapter call
describe table BUS_BOOKING_DB.TRIP_SILVER.int_trip_details
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.bus_booking_dbt.int_trip_details", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:12.598395900+00:00
-- finished_at: 2026-12-22T11:04:12.748759900+00:00
-- elapsed: 150ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.bus_booking_dbt.int_trip_details
-- query_id: 01c93d39-000e-4841-0003-631e001b861e
-- desc: execute adapter call
describe table BUS_BOOKING_DB.TRIP_SILVER.int_trip_details__dbt_tmp
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.bus_booking_dbt.int_trip_details", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:12.751167400+00:00
-- finished_at: 2026-12-22T11:04:12.868669900+00:00
-- elapsed: 117ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.bus_booking_dbt.int_trip_details
-- query_id: 01c93d39-000e-4841-0003-631e001b8622
-- desc: execute adapter call
describe table "BUS_BOOKING_DB"."TRIP_SILVER"."INT_TRIP_DETAILS"
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.bus_booking_dbt.int_trip_details", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:12.877522700+00:00
-- finished_at: 2026-12-22T11:04:13.011876100+00:00
-- elapsed: 134ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.bus_booking_dbt.int_trip_details
-- query_id: 01c93d39-000e-4841-0003-631e001b8626
-- desc: execute adapter call
-- back compat for old kwarg name
  
  begin
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.bus_booking_dbt.int_trip_details", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:13.012001500+00:00
-- finished_at: 2026-12-22T11:04:15.193808+00:00
-- elapsed: 2.2s
-- outcome: success
-- dialect: snowflake
-- node_id: model.bus_booking_dbt.int_trip_details
-- query_id: 01c93d39-000e-49a2-0003-631e001ba292
-- desc: execute adapter call

    
        
            
            
            
            
        
    

    

    merge into BUS_BOOKING_DB.TRIP_SILVER.int_trip_details as DBT_INTERNAL_DEST
        using BUS_BOOKING_DB.TRIP_SILVER.int_trip_details__dbt_tmp as DBT_INTERNAL_SOURCE
        on ((DBT_INTERNAL_SOURCE.TRIP_ID = DBT_INTERNAL_DEST.TRIP_ID))

    
    when matched then update set
        "TRIP_ID" = DBT_INTERNAL_SOURCE."TRIP_ID","BUS_ID" = DBT_INTERNAL_SOURCE."BUS_ID","ROUTE_ID" = DBT_INTERNAL_SOURCE."ROUTE_ID","SOURCE_CITY" = DBT_INTERNAL_SOURCE."SOURCE_CITY","DESTINATION_CITY" = DBT_INTERNAL_SOURCE."DESTINATION_CITY","DISTANCE_KM" = DBT_INTERNAL_SOURCE."DISTANCE_KM","SCHEDULED_DEPARTURE" = DBT_INTERNAL_SOURCE."SCHEDULED_DEPARTURE","SCHEDULED_ARRIVAL" = DBT_INTERNAL_SOURCE."SCHEDULED_ARRIVAL","ACTUAL_DEPARTURE" = DBT_INTERNAL_SOURCE."ACTUAL_DEPARTURE","ACTUAL_ARRIVAL" = DBT_INTERNAL_SOURCE."ACTUAL_ARRIVAL","TRIP_STATUS" = DBT_INTERNAL_SOURCE."TRIP_STATUS","UPDATED_AT" = DBT_INTERNAL_SOURCE."UPDATED_AT","SOURCE_BATCH" = DBT_INTERNAL_SOURCE."SOURCE_BATCH","SOURCE_FILE_NAME" = DBT_INTERNAL_SOURCE."SOURCE_FILE_NAME","SOURCE_ROW_NUMBER" = DBT_INTERNAL_SOURCE."SOURCE_ROW_NUMBER","LOAD_TIMESTAMP" = DBT_INTERNAL_SOURCE."LOAD_TIMESTAMP","SOURCE_SYSTEM" = DBT_INTERNAL_SOURCE."SOURCE_SYSTEM"
    

    when not matched then insert
        ("TRIP_ID", "BUS_ID", "ROUTE_ID", "SOURCE_CITY", "DESTINATION_CITY", "DISTANCE_KM", "SCHEDULED_DEPARTURE", "SCHEDULED_ARRIVAL", "ACTUAL_DEPARTURE", "ACTUAL_ARRIVAL", "TRIP_STATUS", "UPDATED_AT", "SOURCE_BATCH", "SOURCE_FILE_NAME", "SOURCE_ROW_NUMBER", "LOAD_TIMESTAMP", "SOURCE_SYSTEM")
    values
        ("TRIP_ID", "BUS_ID", "ROUTE_ID", "SOURCE_CITY", "DESTINATION_CITY", "DISTANCE_KM", "SCHEDULED_DEPARTURE", "SCHEDULED_ARRIVAL", "ACTUAL_DEPARTURE", "ACTUAL_ARRIVAL", "TRIP_STATUS", "UPDATED_AT", "SOURCE_BATCH", "SOURCE_FILE_NAME", "SOURCE_ROW_NUMBER", "LOAD_TIMESTAMP", "SOURCE_SYSTEM")


/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.bus_booking_dbt.int_trip_details", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:15.193928900+00:00
-- finished_at: 2026-12-22T11:04:15.449359600+00:00
-- elapsed: 255ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.bus_booking_dbt.int_trip_details
-- query_id: 01c93d39-000e-4841-0003-631e001b862a
-- desc: execute adapter call

    commit
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.bus_booking_dbt.int_trip_details", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:15.450560400+00:00
-- finished_at: 2026-12-22T11:04:15.636523200+00:00
-- elapsed: 185ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.bus_booking_dbt.int_trip_details
-- query_id: 01c93d39-000e-4841-0003-631e001b862e
-- desc: execute adapter call
drop view if exists BUS_BOOKING_DB.TRIP_SILVER.int_trip_details__dbt_tmp cascade
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.bus_booking_dbt.int_trip_details", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:15.650519100+00:00
-- finished_at: 2026-12-22T11:04:15.779291300+00:00
-- elapsed: 128ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.bus_booking_dbt.trip_details_snapshot
-- query_id: 01c93d39-000e-4842-0003-631e001b7bde
-- desc: get_relation > list_relations call
SHOW OBJECTS IN SCHEMA "BUS_BOOKING_DB"."TRIP_GOLD" LIMIT 10000;

-- created_at: 2026-12-22T11:04:15.790723300+00:00
-- finished_at: 2026-12-22T11:04:16.193123400+00:00
-- elapsed: 402ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.bus_booking_dbt.trip_details_snapshot
-- query_id: 01c93d39-000e-4841-0003-631e001b8632
-- desc: execute adapter call
select * from (
        select ACTUAL_DEPARTURE, ACTUAL_ARRIVAL, TRIP_STATUS from (
                



SELECT
    TRIP_ID,
    BUS_ID,
    ROUTE_ID,
    SOURCE_CITY,
    DESTINATION_CITY,
    DISTANCE_KM,
    SCHEDULED_DEPARTURE,
    SCHEDULED_ARRIVAL,
    ACTUAL_DEPARTURE,
    ACTUAL_ARRIVAL,
    TRIP_STATUS,
    UPDATED_AT

FROM BUS_BOOKING_DB.TRIP_SILVER.int_trip_details


            ) subq
    ) as __dbt_sbq
    where false
    limit 0
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.bus_booking_dbt.trip_details_snapshot", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:16.197464300+00:00
-- finished_at: 2026-12-22T11:04:16.313107700+00:00
-- elapsed: 115ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.bus_booking_dbt.trip_details_snapshot
-- query_id: 01c93d39-000e-4841-0003-631e001b863a
-- desc: execute adapter call
describe table "BUS_BOOKING_DB"."TRIP_GOLD"."TRIP_DETAILS_SNAPSHOT"
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.bus_booking_dbt.trip_details_snapshot", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:16.327112+00:00
-- finished_at: 2026-12-22T11:04:16.429456800+00:00
-- elapsed: 102ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.bus_booking_dbt.trip_details_snapshot
-- query_id: 01c93d39-000e-4842-0003-631e001b7be2
-- desc: execute adapter call
describe table "BUS_BOOKING_DB"."TRIP_GOLD"."TRIP_DETAILS_SNAPSHOT"
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.bus_booking_dbt.trip_details_snapshot", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:16.435577600+00:00
-- finished_at: 2026-12-22T11:04:17.209512400+00:00
-- elapsed: 773ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.bus_booking_dbt.trip_details_snapshot
-- query_id: 01c93d39-000e-4841-0003-631e001b8642
-- desc: execute adapter call
create or replace temporary table "BUS_BOOKING_DB"."TRIP_GOLD"."TRIP_DETAILS_SNAPSHOT__dbt_tmp"
as (
    
    
    with snapshot_query as (

        



SELECT
    TRIP_ID,
    BUS_ID,
    ROUTE_ID,
    SOURCE_CITY,
    DESTINATION_CITY,
    DISTANCE_KM,
    SCHEDULED_DEPARTURE,
    SCHEDULED_ARRIVAL,
    ACTUAL_DEPARTURE,
    ACTUAL_ARRIVAL,
    TRIP_STATUS,
    UPDATED_AT

FROM BUS_BOOKING_DB.TRIP_SILVER.int_trip_details



    ),

    snapshotted_data as (

        select *, 
    
        TRIP_ID as dbt_unique_key
    

        from "BUS_BOOKING_DB"."TRIP_GOLD"."TRIP_DETAILS_SNAPSHOT"
        where
            
                dbt_valid_to is null
            

    ),

    insertions_source_data as (

        select *, 
    
        TRIP_ID as dbt_unique_key
    
,
            to_timestamp_ntz(convert_timezone('UTC', current_timestamp())) as dbt_updated_at,
            to_timestamp_ntz(convert_timezone('UTC', current_timestamp())) as dbt_valid_from,
            
  
  coalesce(nullif(to_timestamp_ntz(convert_timezone('UTC', current_timestamp())), to_timestamp_ntz(convert_timezone('UTC', current_timestamp()))), null)
  as dbt_valid_to
,
            md5(coalesce(cast(TRIP_ID as varchar ), '')
         || '|' || coalesce(cast(to_timestamp_ntz(convert_timezone('UTC', current_timestamp())) as varchar ), '')
        ) as dbt_scd_id

        from snapshot_query
    ),

    updates_source_data as (

        select *, 
    
        TRIP_ID as dbt_unique_key
    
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
               (snapshotted_data."ACTUAL_DEPARTURE" != source_data."ACTUAL_DEPARTURE"
        or
        (
            ((snapshotted_data."ACTUAL_DEPARTURE" is null) and not (source_data."ACTUAL_DEPARTURE" is null))
            or
            ((not snapshotted_data."ACTUAL_DEPARTURE" is null) and (source_data."ACTUAL_DEPARTURE" is null))
        ) or snapshotted_data."ACTUAL_ARRIVAL" != source_data."ACTUAL_ARRIVAL"
        or
        (
            ((snapshotted_data."ACTUAL_ARRIVAL" is null) and not (source_data."ACTUAL_ARRIVAL" is null))
            or
            ((not snapshotted_data."ACTUAL_ARRIVAL" is null) and (source_data."ACTUAL_ARRIVAL" is null))
        ) or snapshotted_data."TRIP_STATUS" != source_data."TRIP_STATUS"
        or
        (
            ((snapshotted_data."TRIP_STATUS" is null) and not (source_data."TRIP_STATUS" is null))
            or
            ((not snapshotted_data."TRIP_STATUS" is null) and (source_data."TRIP_STATUS" is null))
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
            (snapshotted_data."ACTUAL_DEPARTURE" != source_data."ACTUAL_DEPARTURE"
        or
        (
            ((snapshotted_data."ACTUAL_DEPARTURE" is null) and not (source_data."ACTUAL_DEPARTURE" is null))
            or
            ((not snapshotted_data."ACTUAL_DEPARTURE" is null) and (source_data."ACTUAL_DEPARTURE" is null))
        ) or snapshotted_data."ACTUAL_ARRIVAL" != source_data."ACTUAL_ARRIVAL"
        or
        (
            ((snapshotted_data."ACTUAL_ARRIVAL" is null) and not (source_data."ACTUAL_ARRIVAL" is null))
            or
            ((not snapshotted_data."ACTUAL_ARRIVAL" is null) and (source_data."ACTUAL_ARRIVAL" is null))
        ) or snapshotted_data."TRIP_STATUS" != source_data."TRIP_STATUS"
        or
        (
            ((snapshotted_data."TRIP_STATUS" is null) and not (source_data."TRIP_STATUS" is null))
            or
            ((not snapshotted_data."TRIP_STATUS" is null) and (source_data."TRIP_STATUS" is null))
        ))
        )
    )

    select * from insertions
    union all
    select * from updates

    )

/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.bus_booking_dbt.trip_details_snapshot", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:17.215913300+00:00
-- finished_at: 2026-12-22T11:04:17.364267800+00:00
-- elapsed: 148ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.bus_booking_dbt.trip_details_snapshot
-- query_id: 01c93d39-000e-49a2-0003-631e001ba29e
-- desc: execute adapter call
describe table "BUS_BOOKING_DB"."TRIP_GOLD"."TRIP_DETAILS_SNAPSHOT__dbt_tmp"
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.bus_booking_dbt.trip_details_snapshot", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:17.368133800+00:00
-- finished_at: 2026-12-22T11:04:17.497964400+00:00
-- elapsed: 129ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.bus_booking_dbt.trip_details_snapshot
-- query_id: 01c93d39-000e-4841-0003-631e001b8646
-- desc: execute adapter call
describe table "BUS_BOOKING_DB"."TRIP_GOLD"."TRIP_DETAILS_SNAPSHOT"
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.bus_booking_dbt.trip_details_snapshot", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:17.503101300+00:00
-- finished_at: 2026-12-22T11:04:17.664235500+00:00
-- elapsed: 161ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.bus_booking_dbt.trip_details_snapshot
-- query_id: 01c93d39-000e-49a2-0003-631e001ba2a2
-- desc: execute adapter call
describe table "BUS_BOOKING_DB"."TRIP_GOLD"."TRIP_DETAILS_SNAPSHOT__dbt_tmp"
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.bus_booking_dbt.trip_details_snapshot", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:17.668145500+00:00
-- finished_at: 2026-12-22T11:04:17.772538600+00:00
-- elapsed: 104ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.bus_booking_dbt.trip_details_snapshot
-- query_id: 01c93d39-000e-4842-0003-631e001b7be6
-- desc: execute adapter call
describe table "BUS_BOOKING_DB"."TRIP_GOLD"."TRIP_DETAILS_SNAPSHOT"
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.bus_booking_dbt.trip_details_snapshot", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:17.777322200+00:00
-- finished_at: 2026-12-22T11:04:17.913926600+00:00
-- elapsed: 136ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.bus_booking_dbt.trip_details_snapshot
-- query_id: 01c93d39-000e-4841-0003-631e001b864a
-- desc: execute adapter call
describe table "BUS_BOOKING_DB"."TRIP_GOLD"."TRIP_DETAILS_SNAPSHOT__dbt_tmp"
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.bus_booking_dbt.trip_details_snapshot", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:17.926232300+00:00
-- finished_at: 2026-12-22T11:04:18.463323600+00:00
-- elapsed: 537ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.bus_booking_dbt.trip_details_snapshot
-- query_id: 01c93d39-000e-49a2-0003-631e001ba2a6
-- desc: get_column_schema_from_query adapter call
select * from (
        
    
    with snapshot_query as (

        



SELECT
    TRIP_ID,
    BUS_ID,
    ROUTE_ID,
    SOURCE_CITY,
    DESTINATION_CITY,
    DISTANCE_KM,
    SCHEDULED_DEPARTURE,
    SCHEDULED_ARRIVAL,
    ACTUAL_DEPARTURE,
    ACTUAL_ARRIVAL,
    TRIP_STATUS,
    UPDATED_AT

FROM BUS_BOOKING_DB.TRIP_SILVER.int_trip_details



    ),

    snapshotted_data as (

        select *, 
    
        TRIP_ID as dbt_unique_key
    

        from "BUS_BOOKING_DB"."TRIP_GOLD"."TRIP_DETAILS_SNAPSHOT"
        where
            
                dbt_valid_to is null
            

    ),

    insertions_source_data as (

        select *, 
    
        TRIP_ID as dbt_unique_key
    
,
            to_timestamp_ntz(convert_timezone('UTC', current_timestamp())) as dbt_updated_at,
            to_timestamp_ntz(convert_timezone('UTC', current_timestamp())) as dbt_valid_from,
            
  
  coalesce(nullif(to_timestamp_ntz(convert_timezone('UTC', current_timestamp())), to_timestamp_ntz(convert_timezone('UTC', current_timestamp()))), null)
  as dbt_valid_to
,
            md5(coalesce(cast(TRIP_ID as varchar ), '')
         || '|' || coalesce(cast(to_timestamp_ntz(convert_timezone('UTC', current_timestamp())) as varchar ), '')
        ) as dbt_scd_id

        from snapshot_query
    ),

    updates_source_data as (

        select *, 
    
        TRIP_ID as dbt_unique_key
    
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
               (snapshotted_data."ACTUAL_DEPARTURE" != source_data."ACTUAL_DEPARTURE"
        or
        (
            ((snapshotted_data."ACTUAL_DEPARTURE" is null) and not (source_data."ACTUAL_DEPARTURE" is null))
            or
            ((not snapshotted_data."ACTUAL_DEPARTURE" is null) and (source_data."ACTUAL_DEPARTURE" is null))
        ) or snapshotted_data."ACTUAL_ARRIVAL" != source_data."ACTUAL_ARRIVAL"
        or
        (
            ((snapshotted_data."ACTUAL_ARRIVAL" is null) and not (source_data."ACTUAL_ARRIVAL" is null))
            or
            ((not snapshotted_data."ACTUAL_ARRIVAL" is null) and (source_data."ACTUAL_ARRIVAL" is null))
        ) or snapshotted_data."TRIP_STATUS" != source_data."TRIP_STATUS"
        or
        (
            ((snapshotted_data."TRIP_STATUS" is null) and not (source_data."TRIP_STATUS" is null))
            or
            ((not snapshotted_data."TRIP_STATUS" is null) and (source_data."TRIP_STATUS" is null))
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
            (snapshotted_data."ACTUAL_DEPARTURE" != source_data."ACTUAL_DEPARTURE"
        or
        (
            ((snapshotted_data."ACTUAL_DEPARTURE" is null) and not (source_data."ACTUAL_DEPARTURE" is null))
            or
            ((not snapshotted_data."ACTUAL_DEPARTURE" is null) and (source_data."ACTUAL_DEPARTURE" is null))
        ) or snapshotted_data."ACTUAL_ARRIVAL" != source_data."ACTUAL_ARRIVAL"
        or
        (
            ((snapshotted_data."ACTUAL_ARRIVAL" is null) and not (source_data."ACTUAL_ARRIVAL" is null))
            or
            ((not snapshotted_data."ACTUAL_ARRIVAL" is null) and (source_data."ACTUAL_ARRIVAL" is null))
        ) or snapshotted_data."TRIP_STATUS" != source_data."TRIP_STATUS"
        or
        (
            ((snapshotted_data."TRIP_STATUS" is null) and not (source_data."TRIP_STATUS" is null))
            or
            ((not snapshotted_data."TRIP_STATUS" is null) and (source_data."TRIP_STATUS" is null))
        ))
        )
    )

    select * from insertions
    union all
    select * from updates

    ) as __dbt_sbq
    where false
    limit 0
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.bus_booking_dbt.trip_details_snapshot", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:18.468657700+00:00
-- finished_at: 2026-12-22T11:04:18.610133800+00:00
-- elapsed: 141ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.bus_booking_dbt.trip_details_snapshot
-- query_id: 01c93d39-000e-49a2-0003-631e001ba2aa
-- desc: get_column_schema_from_query adapter call
select * from (
        select to_timestamp_ntz(convert_timezone('UTC', current_timestamp())) as dbt_snapshot_time
    ) as __dbt_sbq
    where false
    limit 0
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.bus_booking_dbt.trip_details_snapshot", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:18.615163500+00:00
-- finished_at: 2026-12-22T11:04:18.758950600+00:00
-- elapsed: 143ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.bus_booking_dbt.trip_details_snapshot
-- query_id: 01c93d39-000e-4841-0003-631e001b864e
-- desc: execute adapter call
begin
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.bus_booking_dbt.trip_details_snapshot", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:18.759064+00:00
-- finished_at: 2026-12-22T11:04:19.369505200+00:00
-- elapsed: 610ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.bus_booking_dbt.trip_details_snapshot
-- query_id: 01c93d39-000e-49a2-0003-631e001ba2ae
-- desc: execute adapter call

    merge into "BUS_BOOKING_DB"."TRIP_GOLD"."TRIP_DETAILS_SNAPSHOT" as DBT_INTERNAL_DEST
    using "BUS_BOOKING_DB"."TRIP_GOLD"."TRIP_DETAILS_SNAPSHOT__dbt_tmp" as DBT_INTERNAL_SOURCE
    on DBT_INTERNAL_SOURCE.dbt_scd_id = DBT_INTERNAL_DEST.dbt_scd_id

    when matched
     
       and DBT_INTERNAL_DEST.dbt_valid_to is null
     
     and DBT_INTERNAL_SOURCE.dbt_change_type in ('update', 'delete')
        then update
        set dbt_valid_to = DBT_INTERNAL_SOURCE.dbt_valid_to

    when not matched
     and DBT_INTERNAL_SOURCE.dbt_change_type = 'insert'
        then insert ("TRIP_ID", "BUS_ID", "ROUTE_ID", "SOURCE_CITY", "DESTINATION_CITY", "DISTANCE_KM", "SCHEDULED_DEPARTURE", "SCHEDULED_ARRIVAL", "ACTUAL_DEPARTURE", "ACTUAL_ARRIVAL", "TRIP_STATUS", "UPDATED_AT", "DBT_UPDATED_AT", "DBT_VALID_FROM", "DBT_VALID_TO", "DBT_SCD_ID")
        values ("TRIP_ID", "BUS_ID", "ROUTE_ID", "SOURCE_CITY", "DESTINATION_CITY", "DISTANCE_KM", "SCHEDULED_DEPARTURE", "SCHEDULED_ARRIVAL", "ACTUAL_DEPARTURE", "ACTUAL_ARRIVAL", "TRIP_STATUS", "UPDATED_AT", "DBT_UPDATED_AT", "DBT_VALID_FROM", "DBT_VALID_TO", "DBT_SCD_ID")


/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.bus_booking_dbt.trip_details_snapshot", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:19.369771300+00:00
-- finished_at: 2026-12-22T11:04:19.603898100+00:00
-- elapsed: 234ms
-- outcome: success
-- dialect: snowflake
-- node_id: snapshot.bus_booking_dbt.trip_details_snapshot
-- query_id: 01c93d39-000e-4841-0003-631e001b8652
-- desc: execute adapter call

    commit
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "snapshot.bus_booking_dbt.trip_details_snapshot", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:19.621253600+00:00
-- finished_at: 2026-12-22T11:04:20.188792700+00:00
-- elapsed: 567ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.bus_booking_dbt.dim_trip_details
-- query_id: 01c93d39-000e-4842-0003-631e001b7bea
-- desc: execute adapter call
create or replace transient  table BUS_BOOKING_DB.TRIP_GOLD.dim_trip_details
    
    
    
    
    as (

WITH TRIP_HISTORY AS (

    SELECT *
    FROM BUS_BOOKING_DB.TRIP_GOLD.trip_details_snapshot

)

SELECT
    ROW_NUMBER() OVER (
        ORDER BY TRIP_ID
    ) AS TRIP_KEY,

    TRIP_ID,
    BUS_ID,
    ROUTE_ID,
    SOURCE_CITY,
    DESTINATION_CITY,
    DISTANCE_KM,

    SCHEDULED_DEPARTURE,
    SCHEDULED_ARRIVAL,

    ACTUAL_DEPARTURE,
    ACTUAL_ARRIVAL,

    TRIP_STATUS,
    CASE
        WHEN DBT_VALID_TO IS NULL THEN 'Y'
        ELSE 'N'
    END AS IS_CURRENT

FROM TRIP_HISTORY
    )

/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.bus_booking_dbt.dim_trip_details", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:20.214866500+00:00
-- finished_at: 2026-12-22T11:04:20.444583600+00:00
-- elapsed: 229ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.bus_booking_dbt.accepted_values_dim_trip_details_TRIP_STATUS__SCHEDULED__IN_PROGRESS__COMPLETED__CANCELLED.e7d1a163b2
-- query_id: 01c93d39-000e-4842-0003-631e001b7bee
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        TRIP_STATUS as value_field,
        count(*) as n_records

    from BUS_BOOKING_DB.TRIP_GOLD.dim_trip_details
    group by TRIP_STATUS

)

select *
from all_values
where value_field not in (
    'SCHEDULED','IN PROGRESS','COMPLETED','CANCELLED'
)



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.bus_booking_dbt.accepted_values_dim_trip_details_TRIP_STATUS__SCHEDULED__IN_PROGRESS__COMPLETED__CANCELLED.e7d1a163b2", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:20.449248700+00:00
-- finished_at: 2026-12-22T11:04:20.583844900+00:00
-- elapsed: 134ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.bus_booking_dbt.not_null_dim_trip_details_TRIP_ID.003244655a
-- query_id: 01c93d39-000e-4842-0003-631e001b7bf2
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select TRIP_ID
from BUS_BOOKING_DB.TRIP_GOLD.dim_trip_details
where TRIP_ID is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.bus_booking_dbt.not_null_dim_trip_details_TRIP_ID.003244655a", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:20.219437200+00:00
-- finished_at: 2026-12-22T11:04:20.600640100+00:00
-- elapsed: 381ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.bus_booking_dbt.test_trip_positive_distance
-- query_id: 01c93d39-000e-49a2-0003-631e001ba2b2
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  SELECT *
FROM BUS_BOOKING_DB.TRIP_GOLD.dim_trip_details
WHERE DISTANCE_KM IS NULL
   OR DISTANCE_KM <= 0
  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.bus_booking_dbt.test_trip_positive_distance", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:21.337481700+00:00
-- finished_at: 2026-12-22T11:04:21.522939100+00:00
-- elapsed: 185ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.bus_booking_dbt.not_null_dim_trip_details_TRIP_KEY.228e28f404
-- query_id: 01c93d39-000e-49a2-0003-631e001ba2ba
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select TRIP_KEY
from BUS_BOOKING_DB.TRIP_GOLD.dim_trip_details
where TRIP_KEY is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.bus_booking_dbt.not_null_dim_trip_details_TRIP_KEY.228e28f404", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:21.296875800+00:00
-- finished_at: 2026-12-22T11:04:21.524715300+00:00
-- elapsed: 227ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.bus_booking_dbt.unique_dim_trip_details_TRIP_KEY.dcede8b97f
-- query_id: 01c93d39-000e-49a2-0003-631e001ba2b6
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    TRIP_KEY as unique_field,
    count(*) as n_records

from BUS_BOOKING_DB.TRIP_GOLD.dim_trip_details
where TRIP_KEY is not null
group by TRIP_KEY
having count(*) > 1



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.bus_booking_dbt.unique_dim_trip_details_TRIP_KEY.dcede8b97f", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:21.496554700+00:00
-- finished_at: 2026-12-22T11:04:21.707279600+00:00
-- elapsed: 210ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.bus_booking_dbt.accepted_values_dim_trip_details_IS_CURRENT__Y__N.2794c34eb7
-- query_id: 01c93d39-000e-4841-0003-631e001b8656
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        IS_CURRENT as value_field,
        count(*) as n_records

    from BUS_BOOKING_DB.TRIP_GOLD.dim_trip_details
    group by IS_CURRENT

)

select *
from all_values
where value_field not in (
    'Y','N'
)



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.bus_booking_dbt.accepted_values_dim_trip_details_IS_CURRENT__Y__N.2794c34eb7", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

-- created_at: 2026-12-22T11:04:21.712364300+00:00
-- finished_at: 2026-12-22T11:04:22.517995900+00:00
-- elapsed: 805ms
-- outcome: success
-- dialect: snowflake
-- node_id: model.bus_booking_dbt.fact_trip_performance
-- query_id: 01c93d39-000e-49a2-0003-631e001ba2be
-- desc: execute adapter call
create or replace transient  table BUS_BOOKING_DB.TRIP_GOLD.fact_trip_performance
    
    
    
    
    as (

WITH CURRENT_TRIPS AS (

    SELECT *
    FROM BUS_BOOKING_DB.TRIP_GOLD.dim_trip_details
    WHERE IS_CURRENT = 'Y'

),

TRIP_METRICS AS (

    SELECT
        TRIP_KEY,
        TRIP_ID,
        BUS_ID,
        ROUTE_ID,

        SOURCE_CITY,
        DESTINATION_CITY,

        DISTANCE_KM,

        SCHEDULED_DEPARTURE,
        SCHEDULED_ARRIVAL,

        ACTUAL_DEPARTURE,
        ACTUAL_ARRIVAL,

        TRIP_STATUS,

        DATEDIFF(
            'MINUTE',
            SCHEDULED_DEPARTURE,
            ACTUAL_DEPARTURE
        ) AS DEPARTURE_DELAY_MINUTES,

        DATEDIFF(
            'MINUTE',
            SCHEDULED_ARRIVAL,
            ACTUAL_ARRIVAL
        ) AS ARRIVAL_DELAY_MINUTES,

        DATEDIFF(
            'MINUTE',
            SCHEDULED_DEPARTURE,
            SCHEDULED_ARRIVAL
        ) AS SCHEDULED_DURATION_MINUTES,

        DATEDIFF(
            'MINUTE',
            ACTUAL_DEPARTURE,
            ACTUAL_ARRIVAL
        ) AS ACTUAL_DURATION_MINUTES,

        CASE
            WHEN TRIP_STATUS = 'COMPLETED' THEN 1
            ELSE 0
        END AS COMPLETED_TRIP_FLAG,

        CASE
            WHEN TRIP_STATUS = 'CANCELLED' THEN 1
            ELSE 0
        END AS CANCELLED_TRIP_FLAG,

        CASE
            WHEN ACTUAL_DEPARTURE IS NULL THEN NULL
            WHEN ACTUAL_DEPARTURE <= SCHEDULED_DEPARTURE THEN 1
            ELSE 0
        END AS ON_TIME_DEPARTURE_FLAG,

        CASE
            WHEN ACTUAL_ARRIVAL IS NULL THEN NULL
            WHEN ACTUAL_ARRIVAL <= SCHEDULED_ARRIVAL THEN 1
            ELSE 0
        END AS ON_TIME_ARRIVAL_FLAG

    FROM CURRENT_TRIPS

)

SELECT *
FROM TRIP_METRICS
    )

/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.bus_booking_dbt.fact_trip_performance", "profile_name": "bus_booking_project_2_profile", "target_name": "dev"} */;

