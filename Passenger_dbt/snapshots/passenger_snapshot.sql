{% snapshot passenger_snapshot %}

{{
    config(
        target_schema='PASSENGER_SNAPSHOTS',
        unique_key='BOOKING_ID',
        strategy='check',
        check_cols=[
            'TRIP_ID',
            'PASSENGER_ID',
            'PASSENGER_NAME',
            'PHONE_NO',
            'EMAIL_ID',
            'SEAT_NUMBER',
            'TICKET_PRICE',
            'BOOKING_STATUS',
            'PAYMENT_ID',
            'PAYMENT_DATE',
            'PAYMENT_METHOD',
            'PAYMENT_STATUS'
        ],
        invalidate_hard_deletes=False
    )
}}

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
FROM {{ ref('int_passengers') }}

{% endsnapshot %}