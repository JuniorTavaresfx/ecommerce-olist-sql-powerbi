SELECT
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    UPPER(geolocation_city)
        AS geolocation_city,
    geolocation_state
INTO silver.geolocation
FROM bronze.geolocation;
