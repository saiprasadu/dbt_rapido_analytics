SELECT
    CITY_ID,
    CITY_NAME,
    STATE_NAME,
    COUNTRY
FROM {{ source('rapido_raw', 'cities') }}
