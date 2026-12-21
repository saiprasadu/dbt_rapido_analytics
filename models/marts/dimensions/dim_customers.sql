SELECT
    c.CUSTOMER_ID,
    c.FIRST_NAME,
    c.LAST_NAME,
    c.FIRST_NAME || ' ' || c.LAST_NAME AS CUSTOMER_NAME,
    c.PHONE_NUMBER,
    c.EMAIL,
    c.SIGNUP_DATE,
    c.HOME_CITY_ID,
    ci.CITY_NAME AS HOME_CITY,
    ci.STATE_NAME AS HOME_STATE,
    a.TOTAL_RIDES,
    a.COMPLETED_RIDES,
    a.CANCELLED_RIDES,
    a.TOTAL_FARE_SPEND,
    a.LAST_RIDE_TIMESTAMP
FROM {{ ref('stg_customers') }} c
LEFT JOIN {{ ref('stg_cities') }} ci ON c.HOME_CITY_ID = ci.CITY_ID
LEFT JOIN {{ ref('int_customer_activity') }} a ON c.CUSTOMER_ID = a.CUSTOMER_ID
