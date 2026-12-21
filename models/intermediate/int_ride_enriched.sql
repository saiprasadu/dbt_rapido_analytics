SELECT
    r.RIDE_ID,
    r.CUSTOMER_ID,
    r.DRIVER_ID,
    r.CITY_ID,
    r.RIDE_TYPE_ID,
    r.BOOKING_TIMESTAMP,
    CAST(r.BOOKING_TIMESTAMP AS DATE) AS RIDE_DATE,
    r.PICKUP_LOCATION,
    r.DROP_LOCATION,
    r.DISTANCE_KM,
    r.DURATION_MINUTES,
    r.RIDE_STATUS,
    r.FARE_AMOUNT,
    c.CITY_NAME,
    c.STATE_NAME,
    rt.RIDE_TYPE_NAME,
    cu.FIRST_NAME || ' ' || cu.LAST_NAME AS CUSTOMER_NAME,
    d.FIRST_NAME || ' ' || d.LAST_NAME AS DRIVER_NAME
FROM {{ ref('stg_rides') }} r
LEFT JOIN {{ ref('stg_cities') }} c ON r.CITY_ID = c.CITY_ID
LEFT JOIN {{ ref('stg_ride_types') }} rt ON r.RIDE_TYPE_ID = rt.RIDE_TYPE_ID
LEFT JOIN {{ ref('stg_customers') }} cu ON r.CUSTOMER_ID = cu.CUSTOMER_ID
LEFT JOIN {{ ref('stg_drivers') }} d ON r.DRIVER_ID = d.DRIVER_ID
