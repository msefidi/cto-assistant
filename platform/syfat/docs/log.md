# SYFAT: log

Newest first. One entry per event or result. Decisions go in `decisions.md`, one line each. Each entry ends with who said it and where, in brackets. Summarise the source; the original stays where it is.

## 2026-12-08: board issues canceled

At Mahyar's request the open SYFAT and On-Demand issues on his board were canceled, except CTO-19 (SYROT and course maintenance): CTO-55, CTO-39, CTO-40, CTO-41, CTO-43, CTO-44. The next steps stay in the briefs; Mahyar plans them again. (Mahyar, session of 8 Dec)

## 2026-12-07: tracking check: what Google is told, against our own orders

Mahyar set the order: tracking first, then each product's campaign (`decisions.md`).

- **Path** (platform code, clone of 5 Nov 2026): the site sends Segment events (`Order Completed`, `Signup Completed`, `MFA 30 Sec`); the browser passes them to the Segment destinations "Google Analytics 4 Web", "Google Ads (Gtag)" and "Google Ads Conversions", each only with consent (Usercentrics since 30 Jun in DE, 9 Jul in AT and CH; nothing before explicit consent since 29 Jul). Google's event names (`purchase_paid`, `purchase_free`, `sign_up`) are not in the code: the mapping sits in Segment or Tag Manager and is not read yet. Server-side events carry no click id.
- **Google's events by month, all campaigns:** until June it counted `purchase_course_is_0`, `purchase_webup`, `purchase_course_isgreaterthan_0` and `purchase_membership`; from July only `purchase_free` and `purchase_paid`. Free bookings were counted before July too.
- **What a free purchase is** (browser order events, Sep to Nov): 68 % free WebUp registrations, 28 % live courses booked at €0 by All Access users. SYFAT appears in 2 order events and On-Demand Accredited in 14: starting an included course creates no order.
- **Coverage:** the browser reports about 35 % of paid course orders (Sep to Nov; 39 to 41 % in Feb to Jun, 25 % in July). Duplicates are under 1 %.
- **Clicks joined to our tables** (clicks 1 Sep to 30 Nov, 30 days after the first click, staff excluded; SQL `sql/google-ads-clicks-to-orders.sql`, extract `data/google_ads_clicks_to_orders_2026-12-07.csv`): `SYFAT_Search` 3,417 clicks, 56 % found in Segment, 328 people identified, 270 of them with an account before the click, 56 new accounts, 19 new members (€12.2k), 15 with a paid booking (€8.3k, 2 of them SYFAT), 40 started a SYFAT course. Google counted 36 sign-ups, 13 free and 7.6 paid purchases (€4.2k) for the same clicks.
- `OnDemand_*_Search`: 6,097 clicks, 61 % found, 1,457 people identified, 1,354 with an account before the click, 94 new accounts, 84 new members (€64.9k), 112 with a paid booking (€61.9k, 2 of them On-Demand Accredited), 462 with free bookings, 58 started an On-Demand Accredited course. Google counted 208 free and 52 paid purchases (€33.9k) and 31 sign-ups.
- Not comparable one to one: Google splits credit across clicks, ours counts anyone who clicked and bought within 30 days; ours sees only identified browsers.

- Board at the end of the day: CTO-55 "Review the SYFAT campaign on our own numbers" created (due 8 Dec); CTO-39 now also covers the event mapping in Segment or Tag Manager; CTO-43 says the On-Demand search terms need the account report or a custom report; both projects have an end-of-day update. Mahyar continues on 8 Dec.
(Mahyar, session of 7 Dec; code read in `fomf-learning-platform`, read-only queries on `fomf-dl`)

## 2026-12-07: search terms and campaign structure read; seven questions set

- Mahyar looks at both products as a performance marketer, with seven opening questions: what a new customer may cost, what Google optimises for, which searches we buy, cost per paying customer, what the ads add, where clicks die after landing, budget split and headroom. He has edit rights in the three accounts and changes nothing until he understands the campaigns and can measure a change; he acts independently of Tina (both in `decisions.md`).
- `SYFAT_Search` is one ad group per account with broad-match keywords only. One keyword carries most of the spend: DE "facharztprüfung allgemeinmedizin" €4,060 of €5,523; AT "Vorbereitungskurs Medizin" €2,238 of €5,176; CH "lernplan facharztprüfung" CHF 1,016 of 1,823. Ad-group negative keywords: DE 44, CH 32, AT none (shared lists are not in the loaded tables).
- Google reports the search term for only 38 % of the spend in DE, 35 % in AT and 28 % in CH. Of that visible part, exam searches for a specialty we sell take 29 % DE, 31 % AT, 24 % CH; FOMF brand searches 13 %, 14 %, 8 %; exam searches for specialties we do not sell 10 %, 12 %, 5 %; exam searches naming no specialty 11 %, 6 %, 6 %; everything else 36 %, 37 %, 57 % (DE "oberarzt krankenhaus" 216 clicks, "fomf login" in DE and AT, Swiss institutions such as "sgaim", "fmh", "siwf"). SQL: `sql/google-ads-search-terms.sql`.
- The click table (click id, keyword, device, place) starts on 30 Aug 2026; the paid-vs-organic table is empty (Search Console is not linked to the ad accounts); impression share is not in the loaded tables.
- CTO-39 renamed to "Read the ad account setup ourselves: access, conversion goals, budgets".

- Budget and goal, read for the explainer `comms/google-ads-how-it-works.html`: of each account's Google spend from 5 Feb to 5 Dec (DE €131k, AT €109k, CH CHF 123k), `SYFAT_Search` took 4.2 % DE, 4.8 % AT, 1.5 % CH and `OnDemand_*_Search` 4.1 %, 5.1 %, 6.1 %. Daily budgets are about 30 per campaign (On-Demand CH CHF 50), and all six spent their full budget in the 30 days to 5 Dec. Google counted 83 conversions for `SYFAT_Search` (65 % sign-ups, 17 % free purchases, 17 % paid) and 343 for On-Demand (70 % free purchases, 12 % sign-ups, 18 % paid).
- Values Google holds per counted conversion for `SYFAT_Search` (1 Feb to 5 Dec, three accounts): a sign-up about €246 on average (54 sign-ups, €13.3k), a paid purchase about €547, a free purchase €0. The six campaigns bid on the count, so these values do not steer them; `Fachbereiche`, `Brand` and `Leistungen` in DE and `Brand` in CH bid on value. Counts are fractional (4.5 memberships) because Google splits the credit for one order across several clicks.
- Setup of `SYFAT_Search`, read for Mahyar's question whether the setup is wrong: each account has one ad group with one responsive search ad (15 headlines) for all specialties, landing on `/facharztvorbereitungskurs`; headlines name Allgemeinmedizin and Innere Medizin, none names Gynäkologie or Pädiatrie. Live keywords by specialty: DE 23 (6 Allgemeinmedizin, 9 Innere, 1 Gyn, 1 Päd), AT 16 (2, 6, 0, 0), CH 12 (4 Allgemeinmedizin or AIM, 0 Gyn, 0 Päd; the rest name no specialty). Not checked: audiences attached to the campaigns, location and language, ad schedule, the targets and exclusions of the dynamic On-Demand campaigns.
(Mahyar, session of 7 Dec; read-only queries on `fomf-dl.google_ads_raw`)

## 2026-12-07: Google Ads backfill in; conversion setup read

- `fomf-dl.google_ads_raw` is complete without gaps from 1 Feb (DE) and 5 Feb (AT, CH) to 5 Dec 2026, daily transfers healthy; campaign names now in `ads_Campaign_<id>`; CH costs are in CHF. Dec 2025 to Jan 2026 was never queued. Meta is not in BigQuery: only the hand exports to 1 Nov 2026.
- Spend 1 Feb to 5 Dec: `SYFAT_Search` €5.5k DE, €5.2k AT, CHF 1.8k CH; `OnDemand_*_Search` €5.4k DE, €5.6k AT, CHF 7.5k CH.
- Google's conversions are GA4 events. All six SYFAT and On-Demand campaigns bid "Maximize conversions" (count, not value) on a set that includes `purchase_free` and `sign_up` (DE also the engagement event `30s_mfa`, 1,628 conversions). Around 7 Jul 2026 `purchase_membership`, `purchase_webup` and `purchase_course_*` stopped and only `purchase_paid` / `purchase_free` remain, so Google cannot tell a membership from a course or SYFAT from another product. Since 1 Feb `SYFAT_Search` counted 4.5 memberships, 10 paid purchases, 54 sign-ups and 14 free purchases.
- Mahyar queued the Google backfill 25 Nov 2025 to Feb 2026 for all three accounts (done about 9 Dec) and chose the Meta API route: a system user `fomf-dl-ads-reader` with `ads_read` on the app "FOMF Dataloader" (ID 1390416533030069), View performance on the three ad accounts. The token request waits for a second business admin to approve it (expires 14 Dec).
- Segment keeps the click ids in the page URL: in Nov–Dec 15.1k browsers arrived with a gclid (plus gbraid/wbraid and fbclid), 5.3k of them already with a user id on the same rows. So paid clicks can be joined to our own orders.

(Mahyar, session of 7 Dec; read-only queries on `fomf-dl.google_ads_raw` and `segment_raw_unify.pages`)

## 2026-11-26: channel ledger for SYFAT and On-Demand

Mahyar asked for one structure for "which channels, how much spent, how much returned" across both products. Result: the page "SYFAT & On-Demand Channel Ledger", 1 Nov 2025 to 25 Nov 2026, https://claude.ai/artifact/HzhJhSheFKzhAo3GN3f13f, source `comms/channel-ledger.html`, data block built by `tools/build_channel_ledger.py`.

- Stand-alone purchases are paid non-member bookings in `analysis.fct_course_bookings`: SYFAT 7 orders, €5.4k (first in Apr 2026); On-Demand 23 orders, €14.8k (22 of them since Jul 2026). This closes the open point on the order table.
- New members on the agreed intent rule: SYFAT-led 164 with €88.1k joining fees, On-Demand-led 204 with €129.6k.
- `SYFAT_Search` visits rose from 81–174 a month (Dec–Jun) to 474–600 from Jul 2026; SYFAT-led members stayed at 13.0 and 12.5 a month and course starts did not follow. Seasonality is not controlled.
- 52 new members clicked `SYFAT_Search` in the 30 days before joining (17 of them SYFAT-led); 90 clicked `OnDemand_*_Search` (4 On-Demand-led, 62 Refresher-led, 48 joined in Nov). Segment sees 66 % of new members.
- Spend visible so far: Meta, 12 months, €0 for SYFAT and €434 for On-Demand; Google on the 2 to 5 days loaded, `SYFAT_Search` about 32 a day per account and `OnDemand_*_Search` 30 to 51.

(Mahyar, session of 26 Nov; SQL in `sql/`, extracts in `data/`)

## 2026-11-26: Meta spend exported, page for the medical meeting

Mahyar exported 12 months (1 Nov 2025 to 1 Nov 2026) from the three Meta ad accounts (`data/ads_meta_{de,at,ch}_2026-11-26.csv`; CH at ad level, in CHF). Meta spend: DE €70.0k, AT €55.0k, CH CHF 55.8k (about €184k in total with CHF × 1.05), of which €0 for SYFAT; the SYFAT campaigns "THINK (SEE) SYFAT 04.25" (DE) and "SYFAT Post Boost 01.25" (AT) spent nothing in the period. Live courses and PJ/KPJ/WSJ-Begleiter take most of it; monthly spend dropped from August. Google Ads, first loaded day (24 Nov): `SYFAT_Search` €30 in DE and €30 in AT, 0 Google conversions. For Mahyar's meeting with the medical team a private page was published (German): SYFAT visitors by source and new SYFAT users by month since August, plus a Meta tab, https://claude.ai/artifact/TZVYpNoCmeN9qns1rH8Wbw, source `comms/syfat-marketing-seit-august.html`. The Meta API route is paused: Meta blocked business settings on a new device for about 80 minutes. (Mahyar, session of 26 Nov)

## 2026-11-26: paid visibility started

Mahyar started SYFAT marketing work, beginning with paid: the Google Ads and Meta accounts are shared across all FOMF products, so first a plan to see what is running. Segment UTM data (26 Aug to 26 Nov) shows 4,240 SYFAT page visitors: 40 % from the Google campaign `SYFAT_Search`, 18 % from other Google campaigns, 1 % from Meta (no SYFAT Meta campaign), 40 % untagged. `utm_term` is empty on Google; Meta tags are inconsistent. Plan and recipe for the spend exports in `paid-visibility.md`. Mahyar chose the API route instead: dataset `fomf-dl.google_ads_raw` created (europe-west3, empty); the Data Transfer API is already enabled and no Google Ads transfer existed. The transfers themselves need Mahyar's Google consent in the console. Mahyar set up `google-ads-de`, `google-ads-ch` and `google-ads-at`; a DE test day (24 Nov) loaded with spend per campaign id; backfills from Feb 2026 queued for all three (about 7.5 days). The Dec 2025 to Jan 2026 backfill is still open; campaign names not loaded yet. (Mahyar, session of 26 Nov)

## 2026-11-15: folder brought into the initiative shape; catch-up

Brief rewritten into the template shape, decisions moved to `decisions.md`, log converted. Catch-up searched Outlook, Teams, Notion and Linear from 22 Sep; Slack, SharePoint and HubSpot were not searched. The Linear project "SYFAT SEO Baseline" has not changed since 22 Sep: all 14 issues in Backlog, PLA-2014 unassigned, target date 23 Oct passed. No baseline was produced in this folder. (session of 15 Nov)

## 2026-11-12: user survey discussed

Vahid set up the meeting "Survey SYFAT" with Marie and Mahyar to consult on surveying SYFAT users. Marie shared her concept afterwards: a 9-question online survey of about 3 to 4 minutes for all SYFAT users in DE, AT and CH, running 10 weeks, plus 5 to 8 interviews; separate links for light users (under 1 hour watched, about 670), heavy users (about 940) and members who cancelled or did not renew. Her baseline from Metabase (2 Nov): 1,666 users, 2,127 enrolments, median about 102 minutes watched, 15% under 5 minutes, 74% of users are active members and 34% of those have submitted a cancellation; Gyn and Päd have only 22 and 12 enrolments. Still open on her list: survey tool, engineering integration or transactional e-mail, interview guide; no incentive for now. (Vahid, Outlook calendar "Survey SYFAT"; Marie Fiebig, Teams 1:1 chat and meeting chat, Notion "SYFAT User Survey - Konzept & Fragebogen")

## 2026-11-05: Notion project page updated

Marie's page (dated 28 Sep, last edited 5 Nov) now lists Tina and Mahyar as marketing and Isgard and Marie as project leads. New plans: Psychiatrie 11/2026 to 01/2027, Gyn and Päd content extension 09 to 12/2026 (running), AM and IM update 01 to 03/2027, FAQ, explainer video, KI chatbot and user survey with concepts written, competitor analysis done, a voucher after a passed Facharzt exam. The livestream course will probably get Dr. Landgraf as scientific lead. The "Marketing - SYFAT" sub-page lists channels: Google Ads per specialty, no social media running, last SYFAT newsletter Feb 2025, Jungärzte flyer mailed 09/2026, planned ChatGPT ads and Meta ads. (Marie Fiebig, Notion "SYFAT - Systematisiertes Facharzttraining" and "Marketing - SYFAT")

## 2026-10-26: marketing-performance dashboard in progress

In his first weekly update to Habib, Wafa and Erfan, Mahyar wrote that for On-Demand and SYFAT he is building a dashboard for marketing performance and will keep focusing on it. The dashboard is not in this folder or the Artifact Index. (Mahyar, Teams group chat, 26 Oct)

## 2026-10-14: Tina asks for a newsletter strategy and better URLs

Replying to the EB's priorities, Tina asked for reliable planning, fixed launch timings, technical support and operational relief. She wants one newsletter strategy across all offers and audiences rather than single newsletters for SYFAT or OnDemand accredited courses, with a two-day workshop with Andreas and Engineering. She also asked for a hierarchical URL structure with speaking URLs for SEA and SEO. (Tina Hoffmann, mail "AW: Prioritäten in der Vermarktung")

## 2026-10-13: EB sets marketing priorities

After Tina's message to the EB of 12 Oct about hurdles in marketing, the EB set marketing's priorities for the next two months and gave Mahyar the marketing responsibility for SYFAT and OnDemand accredited courses (line in `decisions.md`). Habib is also preparing a job posting for performance marketing. (Habib, mail "Prioritäten in der Vermarktung"; Tina Hoffmann, Teams, 12 Oct)

## 2026-10-08: Marketing - SYFAT page shared

Marie posted her Notion page "Marketing - SYFAT" in the medical team's meeting chat. Wafa wrote in the same chat that SYFAT and OnDemand will be taken to a new level. (Marie Fiebig and Wafa, Teams medical team meeting chat)

## 2026-10-07: team event station on OnDemand and SYFAT

The programme of the FOMF team event has a station B "OnDemand/SYFAT" run by Isgard and Marie, with Sina. What came out of it is not recorded. (Vanessa Schützl, mail "Vorbereitung für Teamevent / Infos zum Programm")

## 2026-10-05: SEO strategy for Facharzt pages missing

Daniela asked to prioritise Claneo's content analysis of the pages the first analysis left out, including CME OnDemand and Facharztvorbereitung pages, for which there is no SEO strategy yet; she could work on most of them without Engineering. The outcome of the jour fixe is not recorded. (Daniela König, mail "AW: Finale Freigabe neue Fachgebiete-Seite")

## 2026-09-25: Mahyar joins the medical team meeting

Wafa told the medical team that the EB decided Mahyar develops the product and marketing strategy for OnDemand and SYFAT with the business owners, and that he joins their Thursday meeting in her place. Marie was away the following week at the Medical Circle. (Wafa and Marie Fiebig, Teams medical team meeting chat)

## 2026-09-22: Linear project "SYFAT SEO Baseline" set up

Mahyar created the empty project P-MKS-238 on the Marketing & SEO team and asked to plan the baseline in it. Filled in: description (baseline = indexed pages, demand and competition, click value, documented KPI set), lead Mahyar, High, 22 Sep to 23 Oct 2026, Platform team added so PLA-2014 fits. Milestones and 14 issues: 1 Pages indexed (PLA-2014, MKS-254 request indexing, MKS-255 Pages/Links exports, MKS-256 hreflang) · 2 Demand and competition (MKS-257 query list, MKS-258 Keyword Planner volumes, MKS-259 SERP check, MKS-260 brand split, MKS-261 paid/organic overlap) · 3 Click value (MKS-267 Segment conversion, MKS-268 stand-alone purchases table) · 4 Baseline documented (MKS-264 KPI set and month-zero values, MKS-265 monthly tracking, MKS-266 review with Marie and Tina). The gap analysis behind it: Search Console covers only the supply side; demand volumes, competitors, conversion value, brand split, the full indexing picture, cross-domain setup and paid cannibalisation were missing. (Mahyar, session of 22 Sep)

## 2026-09-22: organic baseline from Search Console

Search Console API enabled in `fomf-dl`, `tools/gsc.sh` written, 16 months pulled for fomf.de, .at and .ch into `data/gsc_*.tsv`. Findings in `docs/organic-baseline.md`: 150 organic clicks in 16 months on fomf.de (about 1% of site clicks), all on the landing page and one legacy course URL; the four live course pages have zero impressions (not in any sitemap, no server-side internal links, thin server-rendered text, no H1 or canonical, legacy duplicate still live). Demand exists: 17.7k impressions on exam-intent queries; we rank 5 to 8 for the head terms with CTR under 1%, 13 to 49 for Innere Medizin, Gyn and Päd; Dermatologie and Psychiatrie have demand without a product. URL inspection of the Innere Medizin course page: unknown to Google, never crawled. Linear issue PLA-2014 created on the Platform team (High, Backlog), text in `comms/linear-syfat-indexing.md`. (Mahyar, session of 22 Sep)

## 2026-09-22: business owner and Notion page

Mahyar named Marie Fiebig as SYFAT's business owner. Her Notion page (then last edited 30 Jul) was read and folded into the brief: co-lead Isgard Eyberg, marketing contact Tina Hoffmann, approved prices, target group 3 to 12 months before the exam, Psychiatrie planned, the livestream "Facharztvorbereitungskurs" line from Feb/Mar 2027 at €490. Marie said running marketing is mainly Google Ads; only the Jungärzte flyer went out in September (it includes SYFAT); no social media at the moment. (Mahyar, session of 22 Sep; Marie Fiebig, Teams 1:1 chat)

## 2026-09-22: scope answered, product facts collected

Mahyar answered the scope questions: the revenue definition (in `decisions.md`), the medical team owns the content, no other team or docs exist, the content roadmap is probably in scope, marketing budget about €50k. fomf.de read: 4 courses, €590 / €520 single course without CME; the membership "from €580" includes all 4, so it costs less than one course. Next: the last-12-months baseline, starting with the stand-alone order table. (Mahyar, session of 22 Sep)

## 2026-09-22: project set up

Mahyar took over the commercials of SYFAT from the Executive Board, outside his CTO role, with the goal of doubling revenue by Sep 2027; folder and brief created, sister project `../on-demand-accredited/`. Starting facts from `../b2c-value-journey/` (data as of 21 Sep): SYFAT-led share of new B2C members 2% → 4% year over year, peaks 7 to 9% in Apr and Jul 2026; 234 SYFAT-led members paid €122k first-year fees (€523 per member); 9% of members watch SYFAT content in their first 12 months. (Mahyar, session of 22 Sep)
