SELECT
    STATUS_HISTORY_ID,
    RIDE_ID,
    STATUS_NAME,
    STATUS_TIMESTAMP,
    STATUS_NOTE
FROM {{ source('rapido_raw', 'ride_status_history') }}
