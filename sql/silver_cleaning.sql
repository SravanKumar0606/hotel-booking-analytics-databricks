
-- =========================================
-- SILVER LAYER: COMMON DEDUPLICATION LOGIC
-- =========================================

CREATE OR REFRESH MATERIALIZED VIEW silver_bookings_clean AS

WITH ranked_bookings AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY booking_id
            ORDER BY loaded_at, source_file
        ) AS rn
    FROM bronze_hotel_bookings
),

deduplicated AS (
    SELECT *
    FROM ranked_bookings
    WHERE rn = 1
),

cleaned AS (
    SELECT
        booking_id,
        guest_id,
        booking_date,
        check_in_date,
        check_out_date,

        COALESCE(
            nights,
            DATEDIFF(check_out_date, check_in_date)
        ) AS nights,

        hotel_name,

        COALESCE(
            INITCAP(TRIM(city)),
            'Unknown'
        ) AS city,

        INITCAP(TRIM(region)) AS region,
        INITCAP(TRIM(room_type)) AS room_type,

        COALESCE(
            INITCAP(TRIM(booking_channel)),
            'Unknown'
        ) AS booking_channel,

        guests,
        room_rate,

        COALESCE(
            total_amount,
            DATEDIFF(check_out_date, check_in_date) * room_rate
        ) AS total_amount,

        discount_amount,
        INITCAP(TRIM(meal_plan)) AS meal_plan,
        payment_method,
        payment_status,
        booking_status,
        guest_rating

    FROM deduplicated
    WHERE check_out_date > check_in_date
      AND room_rate >= 0
)

SELECT * FROM cleaned;


-- =========================================
-- SILVER LAYER: REJECTED RECORDS
-- =========================================

CREATE OR REFRESH MATERIALIZED VIEW silver_bookings_rejected AS

WITH ranked_bookings AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY booking_id
            ORDER BY loaded_at, source_file
        ) AS rn
    FROM bronze_hotel_bookings
),

deduplicated AS (
    SELECT *
    FROM ranked_bookings
    WHERE rn = 1
)

SELECT
    *,
    CASE
        WHEN check_out_date <= check_in_date
             AND room_rate < 0
            THEN 'Invalid dates and negative room rate'

        WHEN check_out_date <= check_in_date
            THEN 'Check-out is not after check-in'

        WHEN room_rate < 0
            THEN 'Room rate is negative'
    END AS reject_reason

FROM deduplicated

WHERE check_out_date <= check_in_date
   OR room_rate < 0;
