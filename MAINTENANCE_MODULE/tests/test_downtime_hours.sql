SELECT *
FROM {{ ref('int_maintenance') }}
WHERE downtime_hours < 0