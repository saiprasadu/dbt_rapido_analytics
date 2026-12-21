SELECT
    p.PAYMENT_ID,
    p.RIDE_ID,
    r.CUSTOMER_ID,
    r.DRIVER_ID,
    r.CITY_ID,
    p.PAYMENT_TIMESTAMP,
    p.PAYMENT_METHOD,
    p.PAYMENT_STATUS,
    p.AMOUNT AS PAYMENT_AMOUNT,
    p.TRANSACTION_REFERENCE
FROM {{ ref('stg_payments') }} p
LEFT JOIN {{ ref('stg_rides') }} r ON p.RIDE_ID = r.RIDE_ID
