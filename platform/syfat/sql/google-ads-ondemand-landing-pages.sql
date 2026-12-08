-- OnDemand_*_Search (Dynamic Search Ads): clicks and cost by kind of landing page, per account, all days loaded.
-- Google picks the landing page from the pages under /on-demand, so this shows what the budget is spent on.
-- Source: fomf-dl.google_ads_raw.ads_LandingPageStats_<customer id> (DE 7931419529, AT 9196855328, CH 7674753580).
-- Run read-only: bq query --use_legacy_sql=false --project_id=fomf-dl --format=csv < this file
WITH l AS (
  SELECT "DE" a, landing_page_view_unexpanded_final_url u, metrics_clicks k, metrics_cost_micros c FROM `fomf-dl`.google_ads_raw.ads_LandingPageStats_7931419529 WHERE campaign_name="OnDemand_DE_Search"
  UNION ALL SELECT "AT", landing_page_view_unexpanded_final_url, metrics_clicks, metrics_cost_micros FROM `fomf-dl`.google_ads_raw.ads_LandingPageStats_9196855328 WHERE campaign_name="OnDemand_AT_Search"
  UNION ALL SELECT "CH", landing_page_view_unexpanded_final_url, metrics_clicks, metrics_cost_micros FROM `fomf-dl`.google_ads_raw.ads_LandingPageStats_7674753580 WHERE campaign_name="OnDemand_CH_Search"),
p AS (SELECT a, REGEXP_EXTRACT(u, r"https://[^/]+(/[^{?]*)") path, k, c FROM l)
SELECT a,
  CASE WHEN REGEXP_CONTAINS(path, r"syfat") THEN "3 SYFAT course page"
       WHEN REGEXP_CONTAINS(path, r"kursbuecher") THEN "4 Course book of a past live course"
       WHEN REGEXP_CONTAINS(path, r"^/on-demand/?$") THEN "1 On-Demand overview"
       WHEN REGEXP_CONTAINS(path, r"on-demand/ondemand") THEN "2 Accredited course page"
       ELSE "5 Other" END kind,
  SUM(k) clicks, ROUND(SUM(c)/1e6) cost, ROUND(100*SUM(c)/SUM(SUM(c)) OVER (PARTITION BY a)) pct_cost, COUNT(DISTINCT path) pages
FROM p GROUP BY 1,2 ORDER BY 1,2;
