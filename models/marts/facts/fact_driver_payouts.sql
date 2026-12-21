SELECT
    p.PAYOUT_ID,
    p.DRIVER_ID,
    p.PAYOUT_DATE,
    p.PAYOUT_AMOUNT,
    p.PAYOUT_STATUS,
    p.PAYOUT_REFERENCE
FROM {{ ref('stg_driver_payouts') }} p
