
      begin;
    merge into "BUS_BOOKING_DB"."BUS_GOLD"."BUS_DETAILS_SNAPSHOT" as DBT_INTERNAL_DEST
    using "BUS_BOOKING_DB"."BUS_GOLD"."BUS_DETAILS_SNAPSHOT__dbt_tmp" as DBT_INTERNAL_SOURCE
    on DBT_INTERNAL_SOURCE.dbt_scd_id = DBT_INTERNAL_DEST.dbt_scd_id

    when matched
     
       and DBT_INTERNAL_DEST.dbt_valid_to is null
     
     and DBT_INTERNAL_SOURCE.dbt_change_type in ('update', 'delete')
        then update
        set dbt_valid_to = DBT_INTERNAL_SOURCE.dbt_valid_to

    when not matched
     and DBT_INTERNAL_SOURCE.dbt_change_type = 'insert'
        then insert ("BUS_ID", "BUS_NUMBER", "BUS_TYPE", "SEATING_CAPACITY", "OPERATOR_NAME", "BUS_STATUS", "DBT_UPDATED_AT", "DBT_VALID_FROM", "DBT_VALID_TO", "DBT_SCD_ID")
        values ("BUS_ID", "BUS_NUMBER", "BUS_TYPE", "SEATING_CAPACITY", "OPERATOR_NAME", "BUS_STATUS", "DBT_UPDATED_AT", "DBT_VALID_FROM", "DBT_VALID_TO", "DBT_SCD_ID")

;
    commit;
  