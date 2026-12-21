SELECT
    RIDE_TYPE_ID,
    RIDE_TYPE_NAME,
    DESCRIPTION,
    BASE_FARE,
    PER_KM_RATE,
    PER_MINUTE_RATE
FROM {{ source('rapido_raw', 'ride_types') }}
