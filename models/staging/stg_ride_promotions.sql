SELECT
    RIDE_PROMOTION_ID,
    RIDE_ID,
    PROMOTION_ID,
    DISCOUNT_AMOUNT
FROM {{ source('rapido_raw', 'ride_promotions') }}
