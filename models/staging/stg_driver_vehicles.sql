SELECT
    DRIVER_VEHICLE_ID,
    DRIVER_ID,
    VEHICLE_ID,
    VALID_FROM,
    VALID_TO
FROM {{ source('rapido_raw', 'driver_vehicles') }}
