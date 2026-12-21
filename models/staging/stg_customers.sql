SELECT
    CUSTOMER_ID,
    FIRST_NAME,
    LAST_NAME,
    PHONE_NUMBER,
    EMAIL,
    SIGNUP_DATE,
    HOME_CITY_ID
FROM {{ source('rapido_raw', 'customers') }}
