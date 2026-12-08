-- New B2C members Nov 2025 to Nov 2026, one row per member, WITHOUT identifiers:
--   cohort month, country, likely intent (agreed 7-class rule of 20 Sep 2026, copied from
--   archive/b2c-value-journey/sql/cohort_member_rows_all_months.sql, CTEs w7, b7, sig, intent),
--   joining fee in EUR (CHF x 1.05), and which marketing channels the member's browser touched
--   in the 30 days before the order (Segment page views; same channel rules as channel-visits-segment.sql).
-- A member is "seen" when Segment has page views of a browser that was logged in as that user in the window.
-- Members who joined after 18 Nov 2026 have an incomplete 7-day intent window.
-- Run read-only: bq query --use_legacy_sql=false --project_id=fomf-dl --format=csv --max_rows=100000 < this file
-- First run 26 Nov 2026 -> data/new_members_touches_2026-11-26.csv
WITH ord AS (
  SELECT o.id order_id, o.user_id, o.created_at order_at, FORMAT_DATE('%Y-%m', DATE(o.created_at,'Europe/Berlin')) cohort,
         m.country, ROUND(o.total_price / 100 * IF(o.currency = 'CHF', 1.05, 1), 2) fee_eur
  FROM `fomf-dl`.platform_raw_membershipservice.public_membership_order o
  JOIN `fomf-dl`.platform_raw_membershipservice.public_membership m ON m.id=o.membership_id
  JOIN `fomf-dl`.platform_raw_membershipservice.public_user_membership um ON um.created_from_membership_order_id=o.id
  WHERE o.status='PAID' AND (o.group_membership_id IS NULL OR o.group_membership_id='') AND (o.clinic_membership_id IS NULL OR o.clinic_membership_id='')
    AND DATE(o.created_at,'Europe/Berlin') BETWEEN '2025-11-01' AND '2026-11-25' AND um.state='NEWLY_CREATED'),
w7 AS (
  SELECT c.order_id,
    MIN(IF(e.content_brand IN ('SYFAT','SPECIALIST_CERTIFICATE'), e.first_watch_date, NULL)) sy_date,
    MIN(IF(e.content_brand = 'ONDEMAND_ACCREDITED', e.first_watch_date, NULL)) oda_date,
    MIN(IF(IFNULL(e.content_brand,'') NOT IN ('SYFAT','SPECIALIST_CERTIFICATE','ONDEMAND_ACCREDITED'), e.first_watch_date, NULL)) od_date
  FROM ord c JOIN `fomf-dl`.analysis.fct_user_watched_content_events e
    ON e.user_id=c.user_id AND e.first_watch_date BETWEEN DATE(c.order_at,'Europe/Berlin') AND DATE_ADD(DATE(c.order_at,'Europe/Berlin'), INTERVAL 7 DAY)
  GROUP BY 1),
b7 AS (
  SELECT c.order_id,
    MIN(IF(b.original_content_type='LIVE_COURSE', TIMESTAMP_DIFF(b.booking_date, c.order_at, MINUTE), NULL)) ref_min, MIN(IF(b.original_content_type='LIVE_COURSE', DATE(b.booking_date,'Europe/Berlin'), NULL)) ref_date,
    MIN(IF(b.original_content_type='WEBINAR', TIMESTAMP_DIFF(b.booking_date, c.order_at, MINUTE), NULL)) web_min, MIN(IF(b.original_content_type='WEBINAR', DATE(b.booking_date,'Europe/Berlin'), NULL)) web_date
  FROM ord c JOIN `fomf-dl`.analysis.fct_course_bookings b
    ON b.user_id=c.user_id AND b.booking_date BETWEEN c.order_at AND TIMESTAMP_ADD(c.order_at, INTERVAL 7 DAY) AND b.booking_status NOT IN ('CANCELED','CANCELLED')
    AND b.original_content_type IN ('LIVE_COURSE','WEBINAR')
  GROUP BY 1),
sig AS (
  SELECT p.order_id,
    ARRAY(SELECT AS STRUCT t, d, mn FROM UNNEST([STRUCT('Refresher-led' AS t, ref_date AS d, ref_min AS mn), STRUCT('Webinar-led', web_date, web_min),
                                                 STRUCT('On-demand accredited-led', oda_date, NULL), STRUCT('SYFAT-led', sy_date, NULL), STRUCT('On-demand-led', od_date, NULL)]) WHERE d IS NOT NULL) sigs
  FROM ord p LEFT JOIN w7 USING(order_id) LEFT JOIN b7 USING(order_id)),
intent AS (
  SELECT order_id,
    CASE
      WHEN ARRAY_LENGTH(sigs)=0 THEN 'Unknown'
      WHEN ARRAY_LENGTH(sigs)=1 THEN sigs[OFFSET(0)].t
      WHEN (SELECT COUNT(*) FROM UNNEST(sigs) s WHERE s.mn <= 60) > 0 THEN (SELECT s.t FROM UNNEST(sigs) s WHERE s.mn <= 60 ORDER BY s.mn, s.t LIMIT 1)
      ELSE (SELECT IF(COUNT(*)=1, ANY_VALUE(s.t), 'Mixed') FROM UNNEST(sigs) s
            WHERE s.d = (SELECT MIN(x.d) FROM UNNEST(sigs) x)
              AND NOT (s.t='On-demand-led' AND EXISTS(SELECT 1 FROM UNNEST(sigs) y WHERE y.d = s.d AND y.t IN ('On-demand accredited-led','SYFAT-led'))))
    END intent
  FROM sig),
-- Segment: browsers that were ever logged in as the member, and what they touched in the 30 days before the order
ids AS (
  SELECT DISTINCT user_id, anonymous_id FROM `fomf-dl`.segment_raw_unify.pages
  WHERE timestamp >= TIMESTAMP('2025-09-01') AND user_id IS NOT NULL AND user_id IN (SELECT CAST(user_id AS STRING) FROM ord)),
touch AS (
  SELECT o.order_id, COUNT(*) pvs,
    LOGICAL_OR(REGEXP_CONTAINS(LOWER(p.context_page_path), r'facharztvorbereitungskurs|syfat')) saw_syfat_page,
    LOGICAL_OR(REGEXP_CONTAINS(REGEXP_REPLACE(LOWER(p.context_page_path), r'^/(fr-ch|de-ch|de-at|de-de|en)(/|$)', '/'), r'^/on-demand/?$|^/(on-demand|ondemand-kurs)/(ondemand-|cours-a-la-demande)')) saw_oda_page,
    LOGICAL_OR(LOWER(p.context_campaign_source) LIKE 'google%' AND LOWER(p.context_campaign_medium) = 'cpc' AND p.context_campaign_name = 'SYFAT_Search') g_syfat,
    LOGICAL_OR(LOWER(p.context_campaign_source) LIKE 'google%' AND LOWER(p.context_campaign_medium) = 'cpc' AND p.context_campaign_name LIKE 'OnDemand%') g_oda,
    LOGICAL_OR((LOWER(p.context_campaign_source) LIKE 'google%' AND LOWER(p.context_campaign_medium) = 'cpc') OR LOWER(p.context_page_search) LIKE '%gclid=%') g_any,
    LOGICAL_OR((LOWER(p.context_campaign_source) IN ('meta','social','facebook','ig','metaq') AND REGEXP_CONTAINS(LOWER(p.context_campaign_medium), r'paid|apid|scoial|uni')) OR LOWER(p.context_page_search) LIKE '%fbclid=%') meta_paid,
    LOGICAL_OR(REGEXP_CONTAINS(LOWER(IFNULL(p.context_campaign_source,'')), r'^(print|pr…|pri…|tele|field|sp|va|rollup|koop|kal)')) print_events,
    LOGICAL_OR(LOWER(p.context_campaign_medium) = 'email' OR LOWER(p.context_campaign_source) LIKE 'hs_%' OR LOWER(p.context_campaign_source) LIKE 'newsletter%') email,
    LOGICAL_OR(REGEXP_CONTAINS(LOWER(IFNULL(p.context_campaign_source,'')), r'chatgpt|copilot|perplexity|gemini|claude') OR REGEXP_CONTAINS(LOWER(IFNULL(NET.HOST(p.context_page_referrer),'')), r'chatgpt|copilot|perplexity|gemini\.google|claude\.ai')) ai,
    LOGICAL_OR(p.context_campaign_source IS NULL AND REGEXP_CONTAINS(LOWER(IFNULL(NET.HOST(p.context_page_referrer),'')), r'(^|\.)(google|bing|duckduckgo|ecosia|yahoo|startpage|qwant)\.')) organic
  FROM ord o JOIN ids i ON i.user_id = CAST(o.user_id AS STRING)
  JOIN `fomf-dl`.segment_raw_unify.pages p ON p.anonymous_id = i.anonymous_id
    AND p.timestamp >= TIMESTAMP('2025-09-01') AND p.timestamp BETWEEN TIMESTAMP_SUB(o.order_at, INTERVAL 30 DAY) AND o.order_at
  GROUP BY 1)
SELECT o.cohort, o.country, i.intent, o.fee_eur, t.order_id IS NOT NULL seen,
  IFNULL(t.saw_syfat_page, FALSE) saw_syfat_page, IFNULL(t.saw_oda_page, FALSE) saw_oda_page,
  IFNULL(t.g_syfat, FALSE) g_syfat, IFNULL(t.g_oda, FALSE) g_oda, IFNULL(t.g_any, FALSE) g_any, IFNULL(t.meta_paid, FALSE) meta_paid,
  IFNULL(t.print_events, FALSE) print_events, IFNULL(t.email, FALSE) email, IFNULL(t.ai, FALSE) ai, IFNULL(t.organic, FALSE) organic
FROM ord o JOIN intent i USING(order_id) LEFT JOIN touch t USING(order_id)
ORDER BY 1, 2, 3;
