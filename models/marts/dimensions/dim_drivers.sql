SELECT
    d.DRIVER_ID,
    d.FIRST_NAME,
    d.LAST_NAME,
    d.FIRST_NAME || ' ' || d.LAST_NAME AS DRIVER_NAME,
    d.PHONE_NUMBER,
    d.JOIN_DATE,
    d.DRIVER_STATUS,
    d.HOME_CITY_ID,
    c.CITY_NAME AS HOME_CITY,
    p.TOTAL_ASSIGNED_RIDES,
    p.COMPLETED_RIDES,
    p.CANCELLED_RIDES,
    p.GROSS_FARE,
    p.AVG_CUSTOMER_RATING
FROM {{ ref('stg_drivers') }} d
LEFT JOIN {{ ref('stg_cities') }} c ON d.HOME_CITY_ID = c.CITY_ID
LEFT JOIN {{ ref('int_driver_performance') }} p ON d.DRIVER_ID = p.DRIVER_ID
