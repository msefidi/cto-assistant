-- Paid campaigns as Segment sees them: one row per campaign seen on fomf.de/.at/.ch.
-- Source: UTM tags on page views (segment_raw_unify.pages). No spend: spend lives in Google Ads and Meta Ads Manager.
-- Run read-only: bq query --use_legacy_sql=false --project_id=fomf-dl < this file
--   or through Metabase (when gcloud auth has expired): archive/b2c-value-journey/tools/mbq.sh -f <this file>
-- First run 26 Nov 2026 for 26 Aug to 26 Nov 2026 (results in docs/paid-visibility.md).
DECLARE d_from TIMESTAMP DEFAULT TIMESTAMP('2026-08-26');
DECLARE d_to   TIMESTAMP DEFAULT TIMESTAMP('2026-11-26');

SELECT
  LOWER(context_campaign_source) AS src,
  LOWER(context_campaign_medium) AS med,
  context_campaign_name          AS campaign,
  COUNT(DISTINCT anonymous_id)   AS visitors,
  COUNT(DISTINCT IF(REGEXP_CONTAINS(LOWER(context_page_path), r'facharzt|syfat'), anonymous_id, NULL)) AS visitors_on_syfat_pages,
  MIN(DATE(timestamp)) AS first_seen,
  MAX(DATE(timestamp)) AS last_seen,
  APPROX_TOP_COUNT(REGEXP_EXTRACT(context_page_url, r'https?://([^?#]+)'), 1)[OFFSET(0)].value AS top_landing_url
FROM `fomf-dl`.segment_raw_unify.pages
WHERE timestamp >= d_from AND timestamp < d_to
  AND (
        (LOWER(context_campaign_source) = 'google' AND LOWER(context_campaign_medium) = 'cpc')
     OR (LOWER(context_campaign_source) IN ('meta', 'social')
         AND REGEXP_CONTAINS(LOWER(context_campaign_medium), r'paid|scoial|uni'))
  )
GROUP BY 1, 2, 3
ORDER BY 1, visitors DESC;
