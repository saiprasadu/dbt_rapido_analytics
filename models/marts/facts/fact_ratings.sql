SELECT
    rt.RATING_ID,
    rt.RIDE_ID,
    r.CUSTOMER_ID,
    r.DRIVER_ID,
    rt.RATED_BY,
    rt.RATING,
    rt.REVIEW_TEXT,
    rt.RATING_TIMESTAMP
FROM {{ ref('stg_ratings') }} rt
LEFT JOIN {{ ref('stg_rides') }} r ON rt.RIDE_ID = r.RIDE_ID
