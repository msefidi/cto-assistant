-- Visits to SYFAT and On-Demand Accredited pages by channel, month and country site.
-- Source: Segment page views (segment_raw_unify.pages). One visit = one browser (anonymous_id) on one day.
-- Each visit gets ONE channel: the strongest signal seen on any page view of that browser that day, in the
-- priority order of the CASE below (paid first, then owned, then organic, then direct/unknown).
-- Product pages:
--   SYFAT     = path contains "facharztvorbereitungskurs" or "syfat"
--   On-Demand = /on-demand (product page) and /on-demand/<course> or /ondemand-kurs/<course> where the course
--               slug starts with "ondemand-" or "cours-a-la-demande" (not syfat, kursbuecher, handouts, player pages)
-- Run read-only: bq query --use_legacy_sql=false --project_id=fomf-dl --format=csv --max_rows=100000 < this file
-- First run 26 Nov 2026 for 1 Nov 2025 to 25 Nov 2026 -> data/channel_visits_2026-11-26.csv
-- Period: change the two timestamps in the WHERE clause of pv.
WITH pv AS (
  SELECT anonymous_id, DATE(timestamp, 'Europe/Berlin') d,
    LOWER(IFNULL(context_campaign_source, '')) s, LOWER(IFNULL(context_campaign_medium, '')) m, IFNULL(context_campaign_name, '') c,
    LOWER(IFNULL(NET.HOST(context_page_referrer), '')) rh, LOWER(IFNULL(context_page_search, '')) q,
    REGEXP_EXTRACT(NET.HOST(context_page_url), r'fomf\.(de|at|ch)$') site,
    REGEXP_REPLACE(LOWER(context_page_path), r'^/(fr-ch|de-ch|de-at|de-de|en)(/|$)', '/') p
  FROM `fomf-dl`.segment_raw_unify.pages
  WHERE timestamp >= TIMESTAMP('2025-11-01') AND timestamp < TIMESTAMP('2026-11-26')),
day AS (
  SELECT anonymous_id, d, ANY_VALUE(site) site,
    LOGICAL_OR(REGEXP_CONTAINS(p, r'facharztvorbereitungskurs|syfat')) on_syfat,
    LOGICAL_OR(REGEXP_CONTAINS(p, r'^/on-demand/?$|^/(on-demand|ondemand-kurs)/(ondemand-|cours-a-la-demande)')) on_oda,
    LOGICAL_OR(s LIKE 'google%' AND m = 'cpc' AND c = 'SYFAT_Search') g_syfat,
    LOGICAL_OR(s LIKE 'google%' AND m = 'cpc' AND c LIKE 'OnDemand%') g_oda,
    LOGICAL_OR((s LIKE 'google%' AND m = 'cpc') OR s = 'g' OR q LIKE '%gclid=%') g_any,
    LOGICAL_OR((s IN ('meta','social','facebook','ig','metaq') AND REGEXP_CONTAINS(m, r'paid|apid|scoial|uni')) OR q LIKE '%fbclid=%') meta_paid,
    LOGICAL_OR(REGEXP_CONTAINS(s, r'^(print|pr…|pri…|tele|field|sp|va|rollup|koop|kal)')) print_events,
    LOGICAL_OR(m = 'email' OR s LIKE 'hs_%' OR s LIKE 'newsletter%' OR s = 'nl') email,
    LOGICAL_OR(REGEXP_CONTAINS(s, r'chatgpt|copilot|perplexity|gemini|claude') OR REGEXP_CONTAINS(rh, r'chatgpt|copilot|perplexity|gemini\.google|claude\.ai')) ai,
    LOGICAL_OR(s = '' AND REGEXP_CONTAINS(rh, r'(^|\.)(google|bing|duckduckgo|ecosia|yahoo|startpage|qwant)\.')) organic,
    LOGICAL_OR(s <> '' OR (rh <> '' AND NOT REGEXP_CONTAINS(rh, r'fomf\.(de|at|ch)$'))) other_ext
  FROM pv GROUP BY 1, 2),
visit AS (
  SELECT d, site, anonymous_id, product,
    CASE
      WHEN product = 'SYFAT' AND g_syfat THEN '1 Google Ads: own campaign'
      WHEN product = 'On-Demand' AND g_oda THEN '1 Google Ads: own campaign'
      WHEN g_any THEN '2 Google Ads: other campaigns'
      WHEN meta_paid THEN '3 Meta paid'
      WHEN print_events THEN '4 Print, mail, events'
      WHEN email THEN '5 E-mail'
      WHEN ai THEN '6 AI assistants'
      WHEN organic THEN '7 Organic search'
      WHEN other_ext THEN '8 Other tagged or referral'
      ELSE '9 Direct or unknown'
    END channel
  FROM day, UNNEST(ARRAY_CONCAT(IF(on_syfat, ['SYFAT'], []), IF(on_oda, ['On-Demand'], []))) product)
SELECT FORMAT_DATE('%Y-%m', d) month, product, IFNULL(site, '?') site, channel,
  COUNT(*) visits, COUNT(DISTINCT anonymous_id) visitors
FROM visit GROUP BY 1, 2, 3, 4 ORDER BY 1, 2, 3, 4;
