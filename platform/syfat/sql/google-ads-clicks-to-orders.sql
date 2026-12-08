-- Tracking check: what the people behind Google clicks of SYFAT_Search and OnDemand_*_Search did on our side.
-- Clicks 1 Sep to 30 Nov 2026 (the click table starts 30 Aug 2026), outcomes in the 30 days after the first click.
-- Join: Google click id (ads_ClickStats.click_view_gclid) = gclid in the Segment page URL -> browser (anonymous_id)
--   -> user id (a page view of that browser while logged in) -> our own tables. No identifiers in the output.
-- Compare with Google's own count: ads_CampaignConversionStats for the same campaigns and dates.
-- Run read-only: bq query --use_legacy_sql=false --project_id=fomf-dl --format=csv < this file
WITH clk AS (
  SELECT 'SYFAT' c, click_view_gclid g, segments_date d FROM `fomf-dl`.google_ads_raw.ads_ClickStats_7931419529 WHERE campaign_id = 22378480933
  UNION ALL SELECT 'SYFAT', click_view_gclid, segments_date FROM `fomf-dl`.google_ads_raw.ads_ClickStats_9196855328 WHERE campaign_id = 22397634677
  UNION ALL SELECT 'SYFAT', click_view_gclid, segments_date FROM `fomf-dl`.google_ads_raw.ads_ClickStats_7674753580 WHERE campaign_id = 24322611489
  UNION ALL SELECT 'On-Demand', click_view_gclid, segments_date FROM `fomf-dl`.google_ads_raw.ads_ClickStats_7931419529 WHERE campaign_id = 23991823846
  UNION ALL SELECT 'On-Demand', click_view_gclid, segments_date FROM `fomf-dl`.google_ads_raw.ads_ClickStats_9196855328 WHERE campaign_id = 23995311988
  UNION ALL SELECT 'On-Demand', click_view_gclid, segments_date FROM `fomf-dl`.google_ads_raw.ads_ClickStats_7674753580 WHERE campaign_id = 23995604062),
c1 AS (SELECT c, g, MIN(d) d FROM clk WHERE d BETWEEN '2026-09-01' AND '2026-11-30' GROUP BY 1, 2),
pg AS (
  SELECT REGEXP_EXTRACT(context_page_search, r'gclid=([^&#]+)') g, MIN(anonymous_id) anonymous_id
  FROM `fomf-dl`.segment_raw_unify.pages WHERE timestamp >= TIMESTAMP('2026-08-30') AND context_page_search LIKE '%gclid=%' GROUP BY 1),
ids AS (
  SELECT anonymous_id, MIN(user_id) user_id FROM `fomf-dl`.segment_raw_unify.pages
  WHERE timestamp >= TIMESTAMP('2026-06-01') AND user_id IS NOT NULL GROUP BY 1),
m AS (SELECT c1.c, c1.g, c1.d, pg.anonymous_id, ids.user_id FROM c1 LEFT JOIN pg USING(g) LEFT JOIN ids USING(anonymous_id)),
cu AS (SELECT c, user_id, MIN(d) d FROM m WHERE user_id IS NOT NULL GROUP BY 1, 2),
u AS (
  SELECT cu.c, cu.user_id, cu.d, DATE(du.created_at, 'Europe/Berlin') created, IFNULL(du.is_fomf_user, FALSE) staff
  FROM cu LEFT JOIN `fomf-dl`.analysis.dim_users du ON CAST(du.user_id AS STRING) = cu.user_id),
mem AS (
  SELECT u.c, u.user_id, COUNT(*) n, SUM(o.total_price / 100 * IF(o.currency = 'CHF', 1.05, 1)) eur
  FROM u JOIN `fomf-dl`.platform_raw_membershipservice.public_membership_order o ON CAST(o.user_id AS STRING) = u.user_id
  JOIN `fomf-dl`.platform_raw_membershipservice.public_user_membership um ON um.created_from_membership_order_id = o.id
  WHERE o.status = 'PAID' AND o.total_price > 0 AND um.state = 'NEWLY_CREATED'
    AND (o.group_membership_id IS NULL OR o.group_membership_id = '') AND (o.clinic_membership_id IS NULL OR o.clinic_membership_id = '')
    AND DATE(o.created_at, 'Europe/Berlin') BETWEEN u.d AND DATE_ADD(u.d, INTERVAL 30 DAY)
  GROUP BY 1, 2),
bk AS (
  SELECT u.c, u.user_id,
    COUNTIF(b.booking_status = 'PAID' AND b.total_price > 0 AND NOT IFNULL(b.is_member, FALSE)) paid_n,
    SUM(IF(b.booking_status = 'PAID' AND b.total_price > 0 AND NOT IFNULL(b.is_member, FALSE), b.individual_revenue_eur, 0)) paid_eur,
    COUNTIF(b.booking_status = 'PAID' AND b.total_price > 0 AND NOT IFNULL(b.is_member, FALSE) AND b.brand_type IN ('SYFAT','SPECIALIST_CERTIFICATE')) paid_syfat,
    COUNTIF(b.booking_status = 'PAID' AND b.total_price > 0 AND NOT IFNULL(b.is_member, FALSE) AND b.brand_type = 'ONDEMAND_ACCREDITED') paid_oda,
    COUNTIF(IFNULL(b.total_price, 0) = 0 OR IFNULL(b.is_member, FALSE)) free_n,
    COUNTIF((IFNULL(b.total_price, 0) = 0 OR IFNULL(b.is_member, FALSE)) AND b.original_content_type = 'WEBINAR') free_webinar
  FROM u JOIN `fomf-dl`.analysis.fct_course_bookings b ON CAST(b.user_id AS STRING) = u.user_id
  WHERE b.booking_status NOT IN ('CANCELED','CANCELLED') AND DATE(b.booking_date, 'Europe/Berlin') BETWEEN u.d AND DATE_ADD(u.d, INTERVAL 30 DAY)
  GROUP BY 1, 2),
st AS (
  SELECT u.c, u.user_id,
    LOGICAL_OR(e.content_brand IN ('SYFAT','SPECIALIST_CERTIFICATE')) st_syfat, LOGICAL_OR(e.content_brand = 'ONDEMAND_ACCREDITED') st_oda
  FROM u JOIN `fomf-dl`.analysis.fct_user_watched_content_events e ON CAST(e.user_id AS STRING) = u.user_id
  WHERE e.content_brand IN ('SYFAT','SPECIALIST_CERTIFICATE','ONDEMAND_ACCREDITED') AND e.first_watch_date BETWEEN u.d AND DATE_ADD(u.d, INTERVAL 30 DAY)
  GROUP BY 1, 2),
cl AS (SELECT c, COUNT(*) clicks, COUNTIF(anonymous_id IS NOT NULL) clicks_in_segment, COUNT(DISTINCT anonymous_id) browsers, COUNTIF(user_id IS NOT NULL) clicks_with_user FROM m GROUP BY 1)
SELECT cl.c campaign, cl.clicks, cl.clicks_in_segment, cl.browsers, COUNT(DISTINCT u.user_id) users,
  COUNT(DISTINCT IF(u.staff, u.user_id, NULL)) staff,
  COUNT(DISTINCT IF(NOT u.staff AND u.created < u.d, u.user_id, NULL)) existing_accounts,
  COUNT(DISTINCT IF(NOT u.staff AND u.created >= u.d, u.user_id, NULL)) new_accounts,
  COUNT(DISTINCT IF(NOT u.staff, mem.user_id, NULL)) new_members, ROUND(SUM(IF(NOT u.staff, mem.eur, 0))) member_fees_eur,
  COUNT(DISTINCT IF(NOT u.staff AND bk.paid_n > 0, bk.user_id, NULL)) paid_booking_users, ROUND(SUM(IF(NOT u.staff, bk.paid_eur, 0))) paid_booking_eur,
  SUM(IF(NOT u.staff, bk.paid_syfat, 0)) paid_syfat_orders, SUM(IF(NOT u.staff, bk.paid_oda, 0)) paid_oda_orders,
  COUNT(DISTINCT IF(NOT u.staff AND bk.free_n > 0, bk.user_id, NULL)) free_booking_users, SUM(IF(NOT u.staff, bk.free_n, 0)) free_bookings, SUM(IF(NOT u.staff, bk.free_webinar, 0)) free_webinar_bookings,
  COUNT(DISTINCT IF(NOT u.staff AND st.st_syfat, st.user_id, NULL)) started_syfat, COUNT(DISTINCT IF(NOT u.staff AND st.st_oda, st.user_id, NULL)) started_oda
FROM cl LEFT JOIN u ON u.c = cl.c LEFT JOIN mem ON mem.c = u.c AND mem.user_id = u.user_id LEFT JOIN bk ON bk.c = u.c AND bk.user_id = u.user_id LEFT JOIN st ON st.c = u.c AND st.user_id = u.user_id
GROUP BY 1, 2, 3, 4 ORDER BY 1;
