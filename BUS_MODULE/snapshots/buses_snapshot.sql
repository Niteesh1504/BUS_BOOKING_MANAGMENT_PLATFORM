{% snapshot bus_details_snapshot %}

{{
    config(
        target_schema='BUS_GOLD',
        unique_key='BUS_ID',
        strategy='check',
        check_cols=[
            'BUS_NUMBER',
            'BUS_TYPE',
            'SEATING_CAPACITY',
            'OPERATOR_NAME',
            'BUS_STATUS'
        ]
    )
}}

SELECT
    BUS_ID,
    BUS_NUMBER,
    BUS_TYPE,
    SEATING_CAPACITY,
    OPERATOR_NAME,
    BUS_STATUS

FROM {{ ref('int_bus_details') }}

{% endsnapshot %}