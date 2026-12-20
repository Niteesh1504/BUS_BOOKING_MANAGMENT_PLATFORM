{% snapshot maintenance_snapshot %}

{{
    config(
        target_schema='MAINTENANCE_GOLD',
        unique_key='MAINTENANCE_ID',
        strategy='check',
        check_cols=[
            'BUS_ID',
            'MAINTENANCE_DATE',
            'MAINTENANCE_TYPE',
            'BREAKDOWN_TYPE',
            'MAINTENANCE_COST',
            'FUEL_LITERS',
            'FUEL_COST',
            'DOWNTIME_HOURS',
            'MAINTENANCE_STATUS'
        ]
    )
}}

SELECT
    MAINTENANCE_ID,
    BUS_ID,
    MAINTENANCE_DATE,
    MAINTENANCE_TYPE,
    BREAKDOWN_TYPE,
    MAINTENANCE_COST,
    FUEL_LITERS,
    FUEL_COST,
    DOWNTIME_HOURS,
    MAINTENANCE_STATUS,
    TOTAL_OPERATIONAL_COST,
    UPDATED_AT

FROM {{ ref('int_maintenance') }}

{% endsnapshot %}