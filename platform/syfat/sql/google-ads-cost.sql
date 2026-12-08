-- Google Ads cost, clicks and conversions per account, campaign and day, for the days loaded so far.
-- Source: fomf-dl.google_ads_raw (BigQuery Data Transfer, accounts DE 7931419529, AT 9196855328, CH 7674753580).
-- Campaign names come from BudgetStats (carries campaign_id + campaign_name for all three accounts) until
-- ads_Campaign_<id> exists for DE and CH. Cost is in the account currency (DE, AT: EUR; CH: see ads_Customer when loaded).
-- Run read-only: bq query --use_legacy_sql=false --project_id=fomf-dl --format=csv --max_rows=100000 < this file
-- First run 26 Nov 2026 -> data/google_ads_cost_2026-11-26.csv (only 2 to 4 days per account loaded then)
WITH s AS (
  SELECT 'DE' acct, campaign_id, segments_date d, metrics_cost_micros c, metrics_clicks k, metrics_impressions i, metrics_conversions v FROM `fomf-dl`.google_ads_raw.ads_CampaignBasicStats_7931419529
  UNION ALL SELECT 'AT', campaign_id, segments_date, metrics_cost_micros, metrics_clicks, metrics_impressions, metrics_conversions FROM `fomf-dl`.google_ads_raw.ads_CampaignBasicStats_9196855328
  UNION ALL SELECT 'CH', campaign_id, segments_date, metrics_cost_micros, metrics_clicks, metrics_impressions, metrics_conversions FROM `fomf-dl`.google_ads_raw.ads_CampaignBasicStats_7674753580),
n AS (
  SELECT campaign_id, ANY_VALUE(campaign_name) campaign FROM (
    SELECT campaign_id, campaign_name FROM `fomf-dl`.google_ads_raw.p_ads_BudgetStats_7931419529
    UNION ALL SELECT campaign_id, campaign_name FROM `fomf-dl`.google_ads_raw.p_ads_BudgetStats_9196855328
    UNION ALL SELECT campaign_id, campaign_name FROM `fomf-dl`.google_ads_raw.p_ads_BudgetStats_7674753580) GROUP BY 1)
SELECT acct, IFNULL(n.campaign, CAST(s.campaign_id AS STRING)) campaign, d, ROUND(SUM(c) / 1e6, 2) cost, SUM(k) clicks, SUM(i) impressions, ROUND(SUM(v), 1) conversions
FROM s LEFT JOIN n USING(campaign_id) GROUP BY 1, 2, 3 ORDER BY 1, 2, 3;
