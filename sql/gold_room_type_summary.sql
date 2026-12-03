
CREATE OR REFRESH MATERIALIZED VIEW gold_room_type_summary AS

SELECT
    room_type,
    COUNT(*) AS bookings,

    SUM(
        CASE
            WHEN booking_status = 'Completed' THEN nights
            ELSE 0
        END
    ) AS room_nights,

    SUM(
        CASE
            WHEN booking_status = 'Completed'
            THEN total_amount - discount_amount
            ELSE 0
        END
    ) AS net_revenue,

    AVG(guest_rating) AS avg_rating

FROM silver_bookings_clean
GROUP BY room_type;
