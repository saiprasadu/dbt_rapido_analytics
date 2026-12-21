SELECT
    PAYOUT_ID,
    DRIVER_ID,
    PAYOUT_DATE,
    PAYOUT_AMOUNT,
    PAYOUT_STATUS,
    PAYOUT_REFERENCE
FROM {{ source('rapido_raw', 'driver_payouts') }}
