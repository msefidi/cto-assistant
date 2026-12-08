# SYFAT: commercial ownership

Since September 2026 Mahyar owns the commercials of SYFAT (Systematisiertes Facharzttraining, on-demand preparation for the Facharzt exam) for the Executive Board: pricing, packaging, positioning, go-to-market and marketing. This is not part of his CTO role; he acts as the product's commercial owner, next to the business owner Marie Fiebig. The goal is to double SYFAT's B2C revenue by Sep 2027. The folder was set up on 22 Sep 2026. Sister topic with the same mandate and shape: `../on-demand-accredited/`.

## Status

**As of 7 Dec 2026:** Channel visibility exists as the page "SYFAT & On-Demand Channel Ledger" (`comms/channel-ledger.html`): channels, visible spend and return per month since Nov 2025, for SYFAT and On-Demand. Known: the Google campaign `SYFAT_Search` (DE, AT, CH accounts) is the only channel with its own budget; Meta spent €0 on SYFAT in 12 months; in 13 months 164 SYFAT-led new members paid €88.1k joining fees and 7 stand-alone orders brought €5.4k; the scale-up of `SYFAT_Search` in July 2026 shows no lift in SYFAT-led members or course starts. Google Ads cost per campaign and day is in `fomf-dl.google_ads_raw`, complete from Feb 2026 (Dec 2025 to Jan 2026 loading, done about 9 Dec); Meta is only in the hand exports to 1 Nov 2026, and its API token waits for a second Meta business admin's approval (request expires 14 Dec). The campaigns bid on conversions that count free purchases and sign-ups and, since July 2026, cannot tell memberships from courses or SYFAT from other products (log, 7 Dec). `SYFAT_Search` runs on broad-match keywords only, with most of the spend on one keyword per account; Google shows the search term for about a third of the spend, and of that about 3 in 10 euros go to exam searches for a specialty we sell (log, 7 Dec). Mahyar has edit rights in the accounts and changes nothing before he understands the campaign and can measure the change. Tracking check done on our side (log, 7 Dec): Google gets only the orders the browser reports with consent (about 35 % of paid course orders), a paid purchase carries no product, a free purchase is mostly a free WebUp registration, and starting a SYFAT course sends nothing; of 328 people identified behind `SYFAT_Search` clicks in Sep to Nov, 270 already had an account. Not read yet: the event mapping in Segment or Tag Manager and the conversion settings in the accounts. Not known: print and e-mail cost, and what the ads add beyond members who would have joined anyway. The last-12-months revenue baseline (workstream 1) is not confirmed with Mahyar or Erfan. The Linear project "SYFAT SEO Baseline" is stalled (all issues in Backlog, PLA-2014 unassigned). Marie is preparing a SYFAT user survey.

- **Next step:** review the SYFAT campaign on our own numbers: Mahyar decides what a conversion for SYFAT should be, then keywords, search terms, ad and landing page are judged on new accounts, new All Access users and SYFAT course starts. On-Demand follows as its own review (order agreed 7 Dec; SYFAT first is proposed, not confirmed). Open from the tracking check: the event mapping in Segment or Tag Manager and the conversion settings in the accounts. Mahyar reads the account setup himself and decides the cost ceiling per new member and whether to run an on/off test of `SYFAT_Search`. None of these steps is on the board; Mahyar plans them again (8 Dec). The work runs without Tina (rule below).
- **Next date:** 8 Dec 2026, Mahyar continues. Marie's Notion plan: user survey 12/2026 to 02/2027, SYFAT Psychiatrie 11/2026 to 01/2027.
- **Waiting on:** the Platform team for PLA-2014 (Backlog, unassigned since 22 Sep).

## Goal

Double SYFAT revenue in the 12 months from Sep 2026, so by Sep 2027. Revenue = membership fees attributed to SYFAT-led members plus stand-alone SYFAT course sales, B2C only (B2B is out of scope). The Sep 2027 target is 2× the last-12-months baseline on that definition; the baseline is the first deliverable. The mandate probably includes the content roadmap (new specialties, updates); the medical team produces and owns the content. On 13 Oct the EB also made Mahyar responsible for SYFAT marketing from the business-owner side, with the marketing team supporting mainly in newsletter and print.

## People

| Who | Role here |
|---|---|
| Mahyar | Commercial owner: sets the commercial direction, decides on budget and priorities, owns SYFAT marketing from the business-owner side (EB, 13 Oct). Listed with Tina as marketing on the Notion page |
| Marie Fiebig (fiebig@fomf.org) | Business owner of SYFAT, a doctor in the Medical Unit. Leads the project with Isgard; owns the Notion page and the user survey |
| Isgard Eyberg (eyberg@fomf.org) | Co-lead of the SYFAT project with Marie |
| Tina Hoffmann (hoffmann@fomf.org) | Head of marketing; marketing contact on the Notion page, which says Google Ads keywords are worked out with her. Mahyar acts independently of her here (7 Dec) |
| Daniela König (koenig@fomf.org) | SEO; works with the agency Claneo. Named for SEO work on the Notion page ("noch ausstehend") |
| Vahid | Organised the "Survey SYFAT" meeting on 12 Nov |
| Habib | CGO. Sent the EB's marketing priorities on 13 Oct |
| Wafa | Co-founder; runs the medical team meeting where SYFAT and On-Demand are discussed |
| Erfan | CFO. The baseline is to be aligned with his accounting view |
| Platform team | Owns PLA-2014 (course pages not indexed) |
| Dr. Landgraf | Probably takes over the scientific lead of the SYFAT livestream course (Notion page) |

## Open points

- The last-12-months baseline number does not exist yet, and whether Erfan's accounting view matches is open. (owner: Mahyar)
- The Linear project "SYFAT SEO Baseline" is past all milestone dates with no progress; PLA-2014 has no assignee. Re-plan or close it. (owner: Mahyar)
- Psychiatrie: the Notion page now schedules it for 11/2026 to 01/2027; it is not on fomf.de as of 22 Sep. (owner: Mahyar, with Marie)
- Who runs the Google Ads and Meta accounts (in-house or agency), which conversions they count, and what print and newsletters cost per product is unknown. To be found without Tina: account access and change history in the ad accounts, conversion actions in `fomf-dl.google_ads_raw`, print cost from finance and Habib's "PA-analysis", newsletter sends from HubSpot. Whether a CH price test ever happened is also open. (owner: Mahyar)
- No cost ceiling per new member is set, and no on/off test has shown what `SYFAT_Search` adds. (owner: Mahyar)
- Whether the EB confirmed the €50k marketing budget and who approves individual spends. (owner: Mahyar)
- The marketing-performance dashboard Mahyar said he was building (EB update, 26 Oct) is not in this folder or the Artifact Index. Where it lives is not recorded. (owner: Mahyar)
- The survey needs a tool, an engineering integration or transactional e-mail, and an interview guide (Marie's open list, 12 Nov). (owner: Marie Fiebig)
- Prices: the Notion page lists the same prices as "approved by management 09/2026", where it said EB feedback 07/2026 before. Which date is right is not settled. (owner: Mahyar)

## Rules

- Read the workspace guide `../../AGENTS.md` first (company context, language rules, data-sensitivity rules, preapproved read-only access).
- Keep this mandate separate from Platform and Eviplex engineering work in comms and docs.
- Mahyar acts independently of Tina Hoffmann on this mandate (Mahyar, 7 Dec 2026): do not route questions, checks or hand-offs through her or plan steps that wait on her. Get account, conversion and cost facts from our own sources: `fomf-dl.google_ads_raw`, the ad accounts themselves, Segment, HubSpot and finance.
- No change to a campaign (keywords, bidding goal, budget) before Mahyar understands it and a way to measure the change is in place (Mahyar, 7 Dec 2026). Propose changes with the measurement next to them; Mahyar makes them in the account.
- Keep analyses comparable with `../on-demand-accredited/` and reuse SQL across the two folders where it makes sense.
- Lead every reply with the finding and the numbers in a small table, then one caveat. Mahyar uses these directly in EB slides.
- Short instructions ("simplify", "take this out", "add X"): do exactly that, nothing extra.
- Language: English for internal working docs, SQL and analysis in this folder. German for anything customer-facing (landing pages, newsletters, ads), for Executive Board communications and for Marie, Isgard, Tina and other marketing or medical colleagues. Ask when the audience is unclear.
- Ask before changing an agreed definition, adding a data source outside `fomf-dl`, publishing anything customer-facing, writing to HubSpot, Notion, Linear or Slack, or pasting financials or member-level data into an external tool.
- Pricing decisions, contract terms and revenue figures are financials: never paste them into external tools without explicit approval. The €50k marketing budget is an internal figure.
- Per-member extracts carry no identifiers; financial and member-level figures stay in `fomf-dl`, this folder and private artifacts.
- Price tests only with Mahyar's sign-off.
- Linear issues carry the short version; the evidence stays in `docs/organic-baseline.md` (Mahyar, 22 Sep).

## Source map

| Where | What to search or open |
|---|---|
| Outlook | Search `SYFAT NOT Anmeldestand`, `Facharztvorbereitung`, `"OnDemand akkreditiert"`. Threads: "Prioritäten in der Vermarktung" (Habib, 13 Oct; Tina's reply, 14 Oct), "Finale Freigabe neue Fachgebiete-Seite" (Daniela König, SEO), "Vorbereitung für Teamevent / Infos zum Programm" (Vanessa Schützl, 7 Oct). Calendar: "Survey SYFAT" (Vahid, 12 Nov). Senders: fiebig@, eyberg@, hoffmann@, koenig@. The daily "Anmeldestand" report (Raphaela Groß) matches `SYFAT` but shows its rows at 0. |
| Teams | Search `SYFAT OR Facharztvorbereitung OR Facharzttraining`. Mahyar's 1:1 chat with Marie Fiebig; the medical team's weekly meeting chat (Wafa's meeting; Marie and Isgard post there); the "Survey SYFAT" meeting chat; Mahyar's weekly update to the group chat with Habib, Wafa and Erfan (26 Oct). Tina's message to the EB of 12 Oct on marketing hurdles. |
| Slack | Not searched yet. |
| SharePoint | Not searched yet. |
| Notion | Marie's project page "SYFAT - Systematisiertes Facharzttraining" (https://app.notion.com/p/fomf/SYFAT-Systematisiertes-Facharzttraining-3817afedf30980c99589cda790d78cd0), with sub-pages "Marketing - SYFAT", "SYFAT User Survey - Konzept & Fragebogen", "Wettbewerbsanalyse SYFAT", "KI-Mentor / Coach (Chatbot)", "Konzept Gutschein nach erfolgreicher Facharztprüfung", "Erklärvideo / Anleitung SYFAT", "FAQ-Bereich", "SYFAT - Livestream Kurse", "OP-Lehre Gyn - WebOP", "Landing Page", and the "Roadmap SYFAT" database. |
| Linear | Board project "SYFAT commercials" (private team cto-assistant), no open issues (the campaign, account-setup, ledger-cost and cost-ceiling issues were canceled 8 Dec). Project "SYFAT SEO Baseline", P-MKS-238 (https://linear.app/fomf/project/syfat-seo-baseline-cc39cbac19f3), Marketing & SEO team plus Platform. Issue PLA-2014. |
| Ads | Google Ads and Meta Ads Manager (Mahyar has access; accounts shared by all FOMF products). Google campaign `SYFAT_Search`; On-Demand: `OnDemand_DE/AT/CH_Search`. Segment UTM data: `sql/paid-campaigns-segment.sql` |
| Other | BigQuery `fomf-dl` and Metabase https://fomf2.metabaseapp.com (dashboard "B2C Membership Income", 1816). Google Search Console (`tools/gsc.sh`). fomf.de product and course pages. HubSpot: not searched yet. |

## Files

| File | What |
|---|---|
| `docs/decisions.md` | Every decision, one line each, newest first |
| `docs/log.md` | Dated record of events and results, newest first |
| `docs/organic-baseline.md` | Search Console baseline and findings, 22 May 2025 to 19 Sep 2026 |
| `comms/linear-syfat-indexing.md` | Text of Linear issue PLA-2014 as posted |
| `tools/gsc.sh` | Search Console Search Analytics API helper, read-only |
| `data/gsc_*.tsv` | Search Console extracts pulled 22 Sep 2026, range 2025-05-22 to 2026-09-19 (see `data/gsc_README.txt`): fomf.de site by date, SYFAT pages by date, SYFAT pages × queries for .de, .at and .ch, Facharzt queries across all fomf.de pages |
| `docs/paid-visibility.md` | Paid marketing: campaigns seen in Segment, plan to add spend, export recipe (from 26 Nov 2026) |
| `sql/paid-campaigns-segment.sql` | Paid campaigns (Google, Meta) by UTM from Segment, with visitors on SYFAT pages |
| `comms/channel-ledger.html` | Source of the page "SYFAT & On-Demand Channel Ledger" (https://claude.ai/artifact/HzhJhSheFKzhAo3GN3f13f); covers both products. The prose findings are written by hand, the tables and charts read the data block |
| `tools/build_channel_ledger.py` | Rebuilds the page's data block from the extracts in `data/` |
| `sql/channel-visits-segment.sql`, `sql/product-led-members.sql`, `sql/product-returns.sql`, `sql/google-ads-cost.sql` | The four queries behind the ledger: visits by channel, new members with intent and channel touches, course starts and stand-alone orders, Google Ads cost per campaign and day |
| `data/channel_visits_*.csv`, `data/new_members_touches_*.csv`, `data/product_returns_*.csv`, `data/google_ads_cost_*.csv` | Their extracts of 26 Nov 2026, no identifiers |
| `data/ads_meta_{de,at,ch}_2026-11-26.csv` | Meta Ads Manager exports, 1 Nov 2025 to 1 Nov 2026 (CH at ad level, in CHF) |
| `sql/google-ads-clicks-to-orders.sql`, `data/google_ads_clicks_to_orders_2026-12-07.csv` | Tracking check: Google clicks of both products joined to our accounts, orders and course starts, Sep to Nov 2026 |
| `comms/google-ads-how-it-works.html` | Explainer for Mahyar (7 Dec 2026): account, campaign, ad group; what happens on one search; where budget and the conversion goal steer the money; shown in the session, not published |
| `sql/google-ads-search-terms.sql`, `sql/google-ads-ondemand-landing-pages.sql` | `SYFAT_Search` search terms by intent; On-Demand spend by kind of landing page |
| `comms/syfat-marketing-seit-august.html` | Source of the German page for the medical meeting of 26 Nov (https://claude.ai/artifact/TZVYpNoCmeN9qns1rH8Wbw) |

Conventions: `data/` holds extracts without identifiers, each stating its extraction date. `comms/` holds drafts: EB updates (DE), marketing briefs (DE), team notes (EN). A `docs/definitions.md` (revenue definition, baseline, segments) is to be added once agreed.

## The product

What SYFAT is, catalogue, prices, packaging, data model, audience: `../knowledge/products/syfat.md`. B2C numbers and definitions: `../knowledge/b2c-members.md`. Where the data lives: `../knowledge/data.md`.

## Marie's Notion project page

Read 22 Sep 2026 (then last edited 30 Jul 2026) and again 15 Nov 2026 (last edited 5 Nov 2026). German. What it adds beyond fomf.de:

- **Status and roadmap:** all four courses online (AM, IM, Gyn, Päd; Gyn and Päd went live Jul/Aug 2026). Gyn and Päd content being extended with speaker lectures and lectures from current courses, 09 to 12/2026. AM and IM content update 01 to 03/2027. **Psychiatrie** to be built and launched 11/2026 to 01/2027 (earlier plan: Jul to Sep 2026). Gyn got a new "Operative Gynäkologie" section with 17 WebOP surgery videos (Jul 2026).
- **User experience work (new by Nov 2026):** user research pipeline with the user survey; explainer video (12/2026 to 01/2027) and FAQ section (11/2026), concepts written; competitor analysis of Facharzt preparation courses in DE, AT and CH done; a KI-Mentor / chatbot for case-based exam simulation (12/2026 to 02/2027, concept written).
- **Target group:** primary = doctors in training 3 to 12 months before the Facharztprüfung. Secondary = returners, career changers, doctors refreshing knowledge, doctors anxious about the oral exam, clinics and practices as employers. Needs: structured preparation, confidence for the oral exam, realistic exam cases, orientation in the material.
- **Format:** on-demand online course plus course book / digital materials; didactic focus on exam-relevant topics, structured approach, differential-diagnostic thinking, guideline-based therapy decisions.
- **Marketing so far (2026):** time-limited social media pushes in spring only, Google Search Ads (campaigns per specialty), direct mail with the Jungärzte flyer 09/2026 (flyer updated with Gyn, Päd and Eviplex), promotion in Jungärzte Refreshers, SYFAT banner in current newsletters; last SYFAT newsletter Feb 2025. Tracking via Google Analytics and Google Data Studio. No budget, targets or results are recorded.
- **Marketing planned 2026/2027** ("Marketing - SYFAT" sub-page and project page): track measures (with Mahyar); new social videos (possibly with AllClinical) and more posts, paid and organic, after the event autumn; Meta and possibly LinkedIn paid ads; Google Ads keyword optimisation with Tina; part of the budget into ChatGPT advertising (keywords already shared); a SYFAT newsletter, possibly half-yearly to assistant doctors by specialty; congresses MediFuture (7 Nov), Medical Circle, DGfN Nephro; SEO (Daniela, with Mahyar); FAQ and blog posts; a voucher after a passed Facharzt exam (e.g. €80 towards All Access) to retain doctors as members.
- **Prices** (listed on the page as approved by management; EB feedback 07/2026, now labelled "09/2026"):

| Course | Videos recommended / further | DE/AT | CH |
|---|---|---|---|
| SYFAT AM | 130 / 87 | €590 | CHF 890 |
| SYFAT IM | 86 / 68 | €590 | CHF 890 |
| SYFAT Päd | 55 / 32 | €520 | CHF 780 |
| SYFAT Gyn | 35 / 23 | €520 | CHF 780 |

  Content depth differs a lot: AM has 217 videos, Gyn 58, at the same two price points.
- **Adjacent project, "Facharztvorbereitungskurs" livestream** (same page tree): 3 to 4-day live courses per specialty, CME via LÄK Hessen, sponsored symposia, VoD access afterwards, two-year rhythm. Plan: AM Feb/Mar 2027 (in contact with Events), Gyn autumn 2027, IM Feb/Mar 2028, Päd autumn 2028, Psych open. Planned price €490 / CHF 490 per participant, membership €570 / CHF 860 next to it. Sponsoring and Events contacts are on that page. Treat this as part of the SYFAT commercial line: a second revenue stream and a marketing moment for the on-demand course.

## Workstreams (the commercial funnel, in order)

1. **Baseline:** last-12-months B2C revenue on the agreed definition: (a) first-year and renewal fees of SYFAT-led members (reuse the intent logic from `../../archive/b2c-value-journey/sql/`), (b) stand-alone SYFAT course orders (find the order table; check `platform_raw_membershipservice.*`, `analysis.fct_course_bookings` and the content-order tables). Then the Sep 2027 target = 2× that. Confirm the number with Mahyar; align with Erfan on the accounting view.
2. **Pricing and packaging:** the €590 / €520 single course vs. the €670 All Access Online membership tension (prices: Notion "FOMF All Access"); options: reposition the single course, bundle SYFAT with a membership tier for assistant doctors, exam-timed offers, per-specialty pricing.
3. **Content roadmap:** which specialties next (largest assistant-doctor populations without a SYFAT course; check `dim_users` specialty v2 counts), update cadence, what "4 (inkl. Updates)" promises. With Marie and the medical team, which owns production; the Notion roadmap (Psychiatrie next, livestream courses from 2027) is the starting point.
4. **Audience and positioning:** assistant doctors by specialty and exam timing, DACH split, messaging against the alternatives (books, Repetitorien, peers).
5. **Channels and marketing:** owned first (fomf.de, newsletter, in-platform cross-sell to members who already watch SYFAT content), then paid and partnerships (clinics, Ärztekammern, specialty societies), referral. About €50k budget; plan spend by quarter and expected buyers per channel.
6. **Measurement:** a small recurring Metabase dashboard: revenue by source (membership-attributed vs. stand-alone), new buyers, course starts, completion; monthly review against the doubling path.

## Organic search (Search Console)

Mahyar owns the Search Console properties (`sc-domain:fomf.de`, `fomf.at`, `fomf.ch` and others). `tools/gsc.sh` pulls the Search Analytics API read-only; auth is `gcloud auth application-default login` with the `webmasters.readonly` scope (command in the script header), quota project `fomf-dl` (API enabled 22 Sep 2026). Baseline and findings: `docs/organic-baseline.md`; raw extracts `data/gsc_*.tsv`.

Linear project "SYFAT SEO Baseline" (P-MKS-238, Marketing & SEO team plus Platform, lead Mahyar, High, 22 Sep to 23 Oct 2026, status Backlog). Four milestones: 1 Pages indexed (PLA-2014, MKS-254 to 256) · 2 Demand & competition known (MKS-257 to 261) · 3 Click value known (MKS-267, MKS-268) · 4 Baseline documented (MKS-264 to 266). Work the issues from here and comment results in Linear. MKS-258 and MKS-261 need Google Ads access via Tina Hoffmann and are unassigned.
