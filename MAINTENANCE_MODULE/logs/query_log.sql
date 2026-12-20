-- created_at: 2026-12-20T14:28:08.210503100+00:00
-- finished_at: 2026-12-20T14:28:08.341155+00:00
-- elapsed: 130ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.bus_maintenance_dbt.source_not_null_bus_maintenance_bronze_MAINTENANCE_CLEAN_MAINTENANCE_ID.6d57e63bc3
-- query_id: 01c932c5-000e-4842-0003-631e00134bb6
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select MAINTENANCE_ID
from BUS_BOOKING_DB.MAINTENANCE_BRONZE.MAINTENANCE_CLEAN
where MAINTENANCE_ID is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.bus_maintenance_dbt.source_not_null_bus_maintenance_bronze_MAINTENANCE_CLEAN_MAINTENANCE_ID.6d57e63bc3", "profile_name": "bus_booking_dbt_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T14:28:08.266142200+00:00
-- finished_at: 2026-12-20T14:28:08.398153+00:00
-- elapsed: 132ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.bus_maintenance_dbt.not_null_int_maintenance_BUS_ID.fcab76061c
-- query_id: 01c932c5-000e-4842-0003-631e00134bba
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select BUS_ID
from BUS_BOOKING_DB.MAINTENANCE_DBT_DEV.int_maintenance
where BUS_ID is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.bus_maintenance_dbt.not_null_int_maintenance_BUS_ID.fcab76061c", "profile_name": "bus_booking_dbt_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T14:28:08.287693100+00:00
-- finished_at: 2026-12-20T14:28:08.406333700+00:00
-- elapsed: 118ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.bus_maintenance_dbt.not_null_int_maintenance_MAINTENANCE_DATE.bf7639b128
-- query_id: 01c932c5-000e-4842-0003-631e00134bbe
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select MAINTENANCE_DATE
from BUS_BOOKING_DB.MAINTENANCE_DBT_DEV.int_maintenance
where MAINTENANCE_DATE is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.bus_maintenance_dbt.not_null_int_maintenance_MAINTENANCE_DATE.bf7639b128", "profile_name": "bus_booking_dbt_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T14:28:08.442658900+00:00
-- finished_at: 2026-12-20T14:28:08.558511200+00:00
-- elapsed: 115ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.bus_maintenance_dbt.unique_int_maintenance_MAINTENANCE_ID.496db50115
-- query_id: 01c932c5-000e-4842-0003-631e00134bc2
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    MAINTENANCE_ID as unique_field,
    count(*) as n_records

from BUS_BOOKING_DB.MAINTENANCE_DBT_DEV.int_maintenance
where MAINTENANCE_ID is not null
group by MAINTENANCE_ID
having count(*) > 1



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.bus_maintenance_dbt.unique_int_maintenance_MAINTENANCE_ID.496db50115", "profile_name": "bus_booking_dbt_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T14:28:08.684666200+00:00
-- finished_at: 2026-12-20T14:28:08.838076900+00:00
-- elapsed: 153ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.bus_maintenance_dbt.not_null_int_maintenance_FUEL_COST.0594f60389
-- query_id: 01c932c5-000e-4842-0003-631e00134bc6
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select FUEL_COST
from BUS_BOOKING_DB.MAINTENANCE_DBT_DEV.int_maintenance
where FUEL_COST is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.bus_maintenance_dbt.not_null_int_maintenance_FUEL_COST.0594f60389", "profile_name": "bus_booking_dbt_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T14:28:09.014320700+00:00
-- finished_at: 2026-12-20T14:28:09.138583300+00:00
-- elapsed: 124ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.bus_maintenance_dbt.not_null_int_maintenance_MAINTENANCE_ID.60d858c3f9
-- query_id: 01c932c5-000e-4841-0003-631e00133c02
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select MAINTENANCE_ID
from BUS_BOOKING_DB.MAINTENANCE_DBT_DEV.int_maintenance
where MAINTENANCE_ID is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.bus_maintenance_dbt.not_null_int_maintenance_MAINTENANCE_ID.60d858c3f9", "profile_name": "bus_booking_dbt_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T14:28:08.954401700+00:00
-- finished_at: 2026-12-20T14:28:09.141639500+00:00
-- elapsed: 187ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.bus_maintenance_dbt.not_null_int_maintenance_UPDATED_AT.c33e0487b1
-- query_id: 01c932c5-000e-4842-0003-631e00134bca
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select UPDATED_AT
from BUS_BOOKING_DB.MAINTENANCE_DBT_DEV.int_maintenance
where UPDATED_AT is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.bus_maintenance_dbt.not_null_int_maintenance_UPDATED_AT.c33e0487b1", "profile_name": "bus_booking_dbt_profile", "target_name": "dev"} */;

-- created_at: 2026-12-20T14:28:09.098756600+00:00
-- finished_at: 2026-12-20T14:28:09.232189600+00:00
-- elapsed: 133ms
-- outcome: success
-- dialect: snowflake
-- node_id: test.bus_maintenance_dbt.not_null_int_maintenance_MAINTENANCE_COST.806e1117af
-- query_id: 01c932c5-000e-4841-0003-631e00133c06
-- desc: execute adapter call
select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select MAINTENANCE_COST
from BUS_BOOKING_DB.MAINTENANCE_DBT_DEV.int_maintenance
where MAINTENANCE_COST is null



  
  
      
    ) dbt_internal_test
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.bus_maintenance_dbt.not_null_int_maintenance_MAINTENANCE_COST.806e1117af", "profile_name": "bus_booking_dbt_profile", "target_name": "dev"} */;

