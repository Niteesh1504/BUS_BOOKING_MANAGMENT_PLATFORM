SELECT *
FROM {{ ref('dim_trip_details') }}
WHERE DISTANCE_KM IS NULL
   OR DISTANCE_KM <= 0