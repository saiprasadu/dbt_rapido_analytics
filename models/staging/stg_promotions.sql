SELECT
    PROMOTION_ID,
    PROMO_CODE,
    DESCRIPTION,
    DISCOUNT_TYPE,
    DISCOUNT_VALUE,
    VALID_FROM,
    VALID_TO,
    IS_ACTIVE
FROM {{ source('rapido_raw', 'promotions') }}
