SELECT
    v.VEHICLE_ID,
    v.VEHICLE_TYPE,
    v.REGISTRATION_NUMBER,
    v.MODEL_NAME,
    v.MANUFACTURER,
    v.MODEL_YEAR,
    dv.DRIVER_ID,
    dv.VALID_FROM,
    dv.VALID_TO
FROM {{ ref('stg_vehicles') }} v
LEFT JOIN {{ ref('stg_driver_vehicles') }} dv
    ON v.VEHICLE_ID = dv.VEHICLE_ID
   AND dv.VALID_TO IS NULL
