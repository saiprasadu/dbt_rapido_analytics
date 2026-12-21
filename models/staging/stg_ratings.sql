SELECT
    RATING_ID,
    RIDE_ID,
    RATED_BY,
    RATING,
    REVIEW_TEXT,
    RATING_TIMESTAMP
FROM {{ source('rapido_raw', 'ratings') }}
