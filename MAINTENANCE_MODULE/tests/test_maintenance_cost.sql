SELECT *
FROM {{ ref('int_maintenance') }}
WHERE maintenance_cost < 0