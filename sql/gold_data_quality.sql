
CREATE OR REFRESH MATERIALIZED VIEW gold_data_quality AS

WITH raw_counts AS (
    SELECT
        COUNT(*) AS raw_records,
        COUNT(DISTINCT booking_id) AS unique_booking_ids
    FROM bronze_hotel_bookings
),

clean_counts AS (
    SELECT COUNT(*) AS clean_records
    FROM silver_bookings_clean
),

rejected_counts AS (
    SELECT COUNT(*) AS rejected_records
    FROM silver_bookings_rejected
)

SELECT
    r.raw_records,
    r.unique_booking_ids,
    r.raw_records - r.unique_booking_ids AS duplicate_records,
    c.clean_records,
    j.rejected_records,

    r.raw_records - (
        c.clean_records
        + j.rejected_records
        + (r.raw_records - r.unique_booking_ids)
    ) AS reconciliation_difference,

    CASE
        WHEN r.raw_records = c.clean_records
            + j.rejected_records
            + (r.raw_records - r.unique_booking_ids)
        THEN 'Passed'
        ELSE 'Failed'
    END AS reconciliation_status

FROM raw_counts r
CROSS JOIN clean_counts c
CROSS JOIN rejected_counts j;
