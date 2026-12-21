SELECT
    VEHICLE_ID,
    VEHICLE_TYPE,
    REGISTRATION_NUMBER,
    MODEL_NAME,
    MANUFACTURER,
    MODEL_YEAR
FROM {{ source('rapido_raw', 'vehicles') }}
