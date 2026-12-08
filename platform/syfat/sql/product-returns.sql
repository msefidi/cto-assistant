-- What SYFAT and On-Demand Accredited brought per month, Nov 2025 to Nov 2026 (staff excluded):
--   starts     = users whose first-ever watch of the product falls in the month (fct_user_watched_content_events)
--   standalone = paid non-member bookings of the product (fct_course_bookings, booking_status PAID) and their revenue
-- Product-led new members and their fees come from product-led-members.sql.
-- Run read-only: bq query --use_legacy_sql=false --project_id=fomf-dl --format=csv < this file
-- First run 26 Nov 2026 -> data/product_returns_2026-11-26.csv
WITH fw AS (
  SELECT e.user_id, IF(e.content_brand = 'ONDEMAND_ACCREDITED', 'On-Demand', 'SYFAT') product, MIN(e.first_watch_date) d
  FROM `fomf-dl`.analysis.fct_user_watched_content_events e
  LEFT JOIN `fomf-dl`.analysis.dim_users u ON u.user_id = e.user_id
  WHERE e.content_brand IN ('SYFAT','SPECIALIST_CERTIFICATE','ONDEMAND_ACCREDITED') AND NOT IFNULL(u.is_fomf_user, FALSE)
  GROUP BY 1, 2),
starts AS (SELECT FORMAT_DATE('%Y-%m', d) month, product, COUNT(*) n_starts FROM fw WHERE d BETWEEN '2025-11-01' AND '2026-11-25' GROUP BY 1, 2),
sa AS (
  SELECT FORMAT_DATE('%Y-%m', DATE(booking_date, 'Europe/Berlin')) month, IF(brand_type = 'ONDEMAND_ACCREDITED', 'On-Demand', 'SYFAT') product,
    COUNT(*) standalone_orders, ROUND(SUM(individual_revenue_eur)) standalone_eur
  FROM `fomf-dl`.analysis.fct_course_bookings
  WHERE brand_type IN ('SYFAT','SPECIALIST_CERTIFICATE','ONDEMAND_ACCREDITED') AND booking_status = 'PAID' AND NOT IFNULL(is_fomf_user, FALSE)
    AND DATE(booking_date, 'Europe/Berlin') BETWEEN '2025-11-01' AND '2026-11-25'
  GROUP BY 1, 2)
SELECT month, product, IFNULL(n_starts, 0) starts, IFNULL(standalone_orders, 0) standalone_orders, IFNULL(standalone_eur, 0) standalone_eur
FROM starts FULL JOIN sa USING(month, product) ORDER BY 2, 1;
