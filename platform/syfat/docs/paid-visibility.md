# Paid marketing: what is running (SYFAT first, On-Demand next)

Started 26 Nov 2026. Goal of step 1: see every paid campaign that touches SYFAT (later On-Demand Accredited), what it costs and what it brings, although all FOMF products share the same Google Ads and Meta accounts. Spend is not covered yet: it lives only in Google Ads and Meta Ads Manager.

## What Segment already shows (26 Aug to 26 Nov 2026)

Segment records the UTM tags of every visit on fomf.de, .at and .ch (`segment_raw_unify.pages`), so the campaign list can be read without opening the ad accounts. SQL: `../sql/paid-campaigns-segment.sql`.

**Visitors to SYFAT pages** (`/facharztvorbereitungskurs`, `/on-demand/syfat-*`, `/ondemand-kurs/syfat-*`), distinct, 90 days:

| Source | Visitors | Share |
|---|---|---|
| Google Ads, campaign `SYFAT_Search` | 1,710 | 40 % |
| Google Ads, other campaigns (Brand, OnDemand, Fachbereiche, PMax, …) | 783 | 18 % |
| No UTM (organic, direct, untagged) | 1,683 | 40 % |
| Print (Jungärzte flyer, Postaussendung) | 165 | 4 % |
| HubSpot e-mail | 93 | 2 % |
| Meta | 30 | 1 % |
| **All SYFAT page visitors** | **4,240** | |

Shares overlap a little: one visitor can arrive through several sources.

- **Google:** 27 campaigns ran in the 90 days. Only `SYFAT_Search` is SYFAT-only; it lands on `/facharztvorbereitungskurs`. Its traffic follows the season: about 700 visitors a month in Sep–Oct 2025, under 100 in Feb–Mar 2026 (probably paused or cut back), about 550–590 a month since Jul 2026.
- **On-Demand** has its own Google campaigns per country: `OnDemand_DE_Search` (953 visitors), `OnDemand_AT_Search` (749), `OnDemand_CH_Search` (1,245).
- **Meta:** about 18 campaigns, none for SYFAT. Since Sep 2025 at most 10 Meta visitors a month have reached a SYFAT page. The "social pushes in spring 2026" on Marie's page left no Meta-tagged visits on SYFAT pages: either they were untagged, organic, or pointed elsewhere. The only On-Demand Meta campaign was "OnDemand Kurse (push)", 17–20 Sep 2026, 37 visitors.
- **Tagging gaps:** `utm_term` is empty on all Google campaigns, so keywords and ad groups are not visible outside Google Ads. Meta tags are inconsistent (`meta/paid-social`, `social/meta-paid`, `meta/social-paid`, `meta/paid-scoial`, `meta/uni`) and one campaign sends the literal `{{campaign.name}}`. Google auto-tagging (gclid) is on.

## The plan

| # | Step | Who | Output |
|---|---|---|---|
| 1 | **Spend by API** (decided 26 Nov). Google Ads: dataset `fomf-dl.google_ads_raw` exists (europe-west3); Mahyar creates the Data Transfer Service transfer(s) for the three accounts in the console, daily, with a 12-month backfill. Meta: one-off Marketing API pull with a short-lived read token, later its own transfer. The CSV recipe below is the fallback | Mahyar (consent), Claude (checks, queries) | Spend, clicks, conversions per campaign and day |
| 2 | **Campaign map.** One table: campaign → product (SYFAT, On-Demand, All Access, brand, other) → country → channel. Shared campaigns (Brand, Fachbereiche, PMax) are split by landing page, not by name | Claude, checked by Mahyar | `data/campaign-map.tsv` |
| 3 | **SYFAT paid view.** Spend (step 1) + visitors (Segment) + orders (platform) per month for SYFAT; same for On-Demand. First version without Google cost per month: `../comms/channel-ledger.html` (26 Nov) | Claude | First view of cost per visitor and per buyer |
| 4 | **Find out ourselves** (not through Tina, decided 7 Dec) who runs the accounts (access list and change history in the ad accounts), the budget per campaign and the conversion actions (`fomf-dl.google_ads_raw`; Google's read on 7 Dec is in the log) | Mahyar (account screens), Claude (queries) | Answers in the log |
| 5 | **Tagging rules** for new campaigns: product prefix in the campaign name (`SYFAT_`, `ODA_`), one Meta source/medium (`meta` / `paid-social`), `utm_term={keyword}` and `utm_content` on Google | Mahyar | A short rule set for new campaigns; who applies it is open |
| 6 | **Automate** once steps 1–3 prove useful: Google Ads into `fomf-dl` through the BigQuery Data Transfer Service (native, free); Meta through the Marketing API (a script with a system-user token) or a connector. Needs approval: it writes a new dataset to `fomf-dl` and adds data sources | Mahyar decides; Data/Engineering builds | Daily spend in BigQuery, a Metabase card (workstream 6) |

Steps 1 and 4 can run this week; 2 and 3 follow as soon as the exports are in.

### Export recipe (step 1)

**Google Ads** (each account, if DE, AT and CH are separate): Campaigns → date range last 12 months → Segment → Time → Month → columns: Campaign, Campaign type, Status, Cost, Impressions, Clicks, Conversions, Conv. value → Download CSV. If available, also Keywords for `SYFAT_Search` (keyword, match type, cost, clicks, conversions).

**Meta Ads Manager** (each ad account): Campaigns tab → last 12 months → Breakdown → By time → Month → columns: Campaign name, Objective, Amount spent, Impressions, Link clicks, Results, Result type → Reports → Export table data (CSV).

Save the files as `data/ads_google_<account>_<yyyy-mm-dd>.csv` and `data/ads_meta_<account>_<yyyy-mm-dd>.csv`. Ad spend is internal: it stays in this folder and `fomf-dl`.

## Notes

- Google Ads runs in three separate accounts (Mahyar, 26 Nov 2026). Transfers into `fomf-dl.google_ads_raw` (europe-west3, Standard report, PMax and new tables included, removed items kept, run under Mahyar's account):

| Account | Customer ID | Transfer | Daily run (UTC) |
|---|---|---|---|
| DE | 793-141-9529 | `google-ads-de` | 22:45 |
| CH | 767-475-3580 | `google-ads-ch` | 23:30 |
| AT | 919-685-5328 | `google-ads-at` | 23:15 |

  Backfill runs are spaced about 37 minutes apart, and at most 300 runs may be queued per transfer, so 12 months go in two parts. Started 26 Nov: DE 1 Feb to 24 Nov 2026, CH and AT 5 Feb to 24 Nov 2026 (about 7.5 days each). Still to queue when those finish: all three from 25 Nov 2025 to the start of the first part.
- The first test day (DE, 24 Nov 2026) loaded fine: stats tables `p_ads_*Stats_<customer id>` per day, with cost in micros, clicks and conversions per campaign id. Campaign names are not in the stats tables, and the backfill created no `ads_Campaign_<id>` table; check whether the nightly scheduled run creates it, else add a custom report for campaign names.
- Campaign names for all three accounts are in `p_ads_BudgetStats_<customer id>` (`campaign_id`, `campaign_name`); `sql/google-ads-cost.sql` joins them. `ads_Campaign_<id>` exists only for AT so far.
- Meta ad accounts (Mahyar, 26 Nov 2026): DE 654189408759374, AT 2631923950380187, CH 559739414940497.
- `.env` already holds a Meta ad account id for DE (`FACEBOOK_AD_ACCOUNT_DE`), but no access token, so the Meta API cannot be read from here yet.
- Segment counts browsers (`anonymous_id`), not people. Visitors with ad blockers or no consent may be missing.
