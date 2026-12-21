SELECT *
FROM {{ ref('int_maintenance') }}
WHERE fuel_cost < 0