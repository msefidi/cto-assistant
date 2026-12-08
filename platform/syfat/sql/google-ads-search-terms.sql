-- SYFAT_Search: visible search terms grouped by intent, per account, all days loaded.
-- Source: fomf-dl.google_ads_raw.ads_SearchQueryStats_<customer id> (DE 7931419529, AT 9196855328, CH 7674753580).
-- Google reports only part of the terms: compare the cost here with ads_CampaignBasicStats (7 Dec 2026: 38 % DE, 35 % AT, 28 % CH).
-- The On-Demand campaigns are Dynamic Search Ads; their terms are not in this table.
-- Run read-only: bq query --use_legacy_sql=false --project_id=fomf-dl --format=csv < this file
WITH q AS (
  SELECT "DE" a, LOWER(search_term_view_search_term) t, metrics_cost_micros c, metrics_clicks k, metrics_conversions v FROM `fomf-dl`.google_ads_raw.ads_SearchQueryStats_7931419529 WHERE campaign_id=22378480933
  UNION ALL SELECT "AT", LOWER(search_term_view_search_term), metrics_cost_micros, metrics_clicks, metrics_conversions FROM `fomf-dl`.google_ads_raw.ads_SearchQueryStats_9196855328 WHERE campaign_id=22397634677
  UNION ALL SELECT "CH", LOWER(search_term_view_search_term), metrics_cost_micros, metrics_clicks, metrics_conversions FROM `fomf-dl`.google_ads_raw.ads_SearchQueryStats_7674753580 WHERE campaign_id=24322611489),
b AS (SELECT a, c, k, v, CASE
  WHEN REGEXP_CONTAINS(t, r"fomf|fonf|forum f(ü|ue)r medizin|forum medizin") THEN "1 FOMF brand"
  WHEN REGEXP_CONTAINS(t, r"facharzt|pr(ü|ue)fung|repetitorium|protokoll|vorbereitungskurs|intensivkurs") AND REGEXP_CONTAINS(t, r"allgemeinmedizin|innere|internist|p(ä|ae)diatrie|kinder|gyn(ä|ae)|frauenheil") THEN "2 Exam, specialty we sell"
  WHEN REGEXP_CONTAINS(t, r"facharzt|pr(ü|ue)fung|repetitorium|protokoll|vorbereitungskurs|intensivkurs") AND REGEXP_CONTAINS(t, r"logie|chirurg|an(ä|ae)sth|psychiatr|orthop|urolog|intensivmedizin|hno|augen|arbeitsmedizin|notfall") THEN "3 Exam, specialty we do not sell"
  WHEN REGEXP_CONTAINS(t, r"facharzt|pr(ü|ue)fung|repetitorium|protokoll|vorbereitungskurs|intensivkurs") THEN "4 Exam, no specialty named"
  ELSE "5 Everything else" END bucket FROM q)
SELECT a, bucket, ROUND(SUM(c)/1e6) cost, SUM(k) clicks, ROUND(SUM(v),1) conv, ROUND(100*SUM(c)/SUM(SUM(c)) OVER (PARTITION BY a)) pct_cost, ROUND(100*SUM(k)/SUM(SUM(k)) OVER (PARTITION BY a)) pct_clicks
FROM b GROUP BY 1,2 ORDER BY 1,2
