{% snapshot trip_details_snapshot %}

{{
    config(
        target_schema='TRIP_GOLD',
        unique_key='TRIP_ID',
        strategy='check',
        check_cols=[
            'ACTUAL_DEPARTURE',
            'ACTUAL_ARRIVAL',
            'TRIP_STATUS'
        ]
    )
}}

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

FROM {{ ref('int_trip_details') }}

{% endsnapshot %}