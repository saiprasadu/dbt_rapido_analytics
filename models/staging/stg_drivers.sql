SELECT
    DRIVER_ID,
    FIRST_NAME,
    LAST_NAME,
    PHONE_NUMBER,
    JOIN_DATE,
    DRIVER_STATUS,
    HOME_CITY_ID
FROM {{ source('rapido_raw', 'drivers') }}
