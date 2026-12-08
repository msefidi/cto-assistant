# On-Demand Accredited: log

Newest first. One entry per event or result. Decisions go in `decisions.md`, one line each. Each entry ends with who said it and where, in brackets. Summarise the source; the original stays where it is.

## 2026-12-08: board issues canceled

At Mahyar's request the open SYFAT and On-Demand issues on his board were canceled, except CTO-19 (SYROT and course maintenance): CTO-55, CTO-39, CTO-40, CTO-41, CTO-43, CTO-44. The next steps stay in the briefs; Mahyar plans them again. (Mahyar, session of 8 Dec)

## 2026-12-07: tracking check: the ads reach existing customers

The tracking check for both products is in `../syfat/docs/log.md`, same date. For On-Demand: of 1,457 people identified behind 6,097 clicks (1 Sep to 30 Nov), 1,354 had an account before the click. In the 30 days after, 112 made a paid booking (€61.9k) of which 2 were On-Demand Accredited, 84 became members (€64.9k), 462 made free bookings and 58 started an On-Demand Accredited course. Google counted 208 free purchases, 52 paid and 31 sign-ups. A free purchase is mostly a free WebUp registration or a live course booked at €0 by an All Access user. (Mahyar, session of 7 Dec)

## 2026-12-07: the campaigns are Dynamic Search Ads; landing pages read

- `OnDemand_DE/AT/CH_Search` have no keywords: each is one Dynamic Search Ads ad group, so Google picks the searches and the landing page from the pages under `/on-demand`. Their search terms are not in `fomf-dl.google_ads_raw` (0 rows), so what the budget buys is not visible yet; it needs a custom report in the transfer or a look in the account.
- Where the spend lands (start in Jul 2026 to 5 Dec): DE 53 % accredited course pages, 31 % the `/on-demand` overview, 14 % SYFAT course pages (€765), 2 % course books of past live courses. AT 32 % accredited course pages, 29 % overview, 22 % course books of past live courses (€1,211), 16 % SYFAT pages (€900). CH 97 % the overview (CHF 7,259). SQL: `../syfat/sql/google-ads-ondemand-landing-pages.sql`.
- Mahyar's seven opening questions, his edit rights and the rule to change nothing before he can measure it: `../syfat/docs/log.md`, same date, and `decisions.md`.

(Mahyar, session of 7 Dec; read-only queries on `fomf-dl.google_ads_raw`)

## 2026-12-07: Google Ads backfill in; conversion setup read

Google Ads cost is in `fomf-dl.google_ads_raw` from Feb 2026; `OnDemand_*_Search` spent €5.4k DE, €5.6k AT and CHF 7.5k CH from 1 Feb to 5 Dec. The campaigns bid "Maximize conversions" on GA4 events that include free purchases and sign-ups, and since July Google cannot tell memberships from courses or one product from another. Details in `../syfat/docs/log.md`, same date. (Mahyar, session of 7 Dec)

## 2026-11-26: channel ledger for SYFAT and On-Demand

First view of channels, spend and return for On-Demand, 1 Nov 2025 to 25 Nov 2026, on the page "SYFAT & On-Demand Channel Ledger" (https://claude.ai/artifact/HzhJhSheFKzhAo3GN3f13f; source, SQL and extracts in `../syfat/`).

- Stand-alone purchases are paid non-member bookings in `analysis.fct_course_bookings`: 23 orders, €14.8k, 22 of them since Jul 2026. This closes the open point on the order table.
- On-Demand-led new members (agreed intent rule): 204 with €129.6k joining fees; 14.8 a month in Nov–Jun, 16.0 in Jul–Oct.
- `OnDemand_DE/AT/CH_Search` started in Jul 2026 (341 visits) and reached 1,163 visits in Nov to the 25th. 90 new members clicked it in the 30 days before joining: 4 On-Demand-led, 62 Refresher-led, 48 joined in Nov.
- Spend visible so far: Meta €434 (push 17–20 Sep 2026); Google 30 to 51 a day per account on the 2 to 5 days loaded.

(Mahyar, session of 26 Nov)

## 2026-11-15: folder brought into the initiative shape; catch-up

Brief rewritten into the template shape, decisions moved to `decisions.md`, log converted. Catch-up searched Outlook, Teams, Notion and Linear from 22 Sep; Slack, SharePoint and HubSpot were not searched. No Linear project exists for this product. No baseline was produced in this folder. (session of 15 Nov)

## 2026-11-05: Isgard shares the project page

Isgard posted her Notion page "OnDemand akkreditierte Kurse" in the medical team's meeting chat and added the direct mail of Aug 2026 to GPs and internists in private practice in Niedersachsen, Hamburg, Sachsen, Schleswig-Holstein and Bremen. The page, dated 23 Oct, names Isgard as project lead and Tina as marketing. It lists 8 courses online in DE and AT and 2 in CH, the move to All Access Online with new pricing in 09/2026, a cross-department workshop in 10/2026, and next steps: 2027 offering, new product name, SEO, explainer video, Eviplex link, an offline app. Facts are folded into the brief. (Isgard Eyberg, Teams medical team meeting chat; Notion "OnDemand akkreditierte Kurse", last edited 12 Nov)

## 2026-10-26: marketing-performance dashboard in progress

In his first weekly update to Habib, Wafa and Erfan, Mahyar wrote that for On-Demand and SYFAT he is building a dashboard for marketing performance and will keep focusing on it. The dashboard is not in this folder or the Artifact Index. (Mahyar, Teams group chat, 26 Oct)

## 2026-10-14: Tina asks for a newsletter strategy and better URLs

Replying to the EB's priorities, Tina asked for reliable planning, fixed launch timings, technical support and operational relief. She wants one newsletter strategy across all offers and audiences rather than single newsletters for SYFAT or OnDemand accredited courses, with a two-day workshop with Andreas and Engineering. She also asked for a hierarchical URL structure with speaking URLs for SEA and SEO, using the CME courses as her example. (Tina Hoffmann, mail "AW: Prioritäten in der Vermarktung")

## 2026-10-13: EB sets marketing priorities

After Tina's message to the EB of 12 Oct about hurdles in marketing, the EB set marketing's priorities for the next two months and gave Mahyar the marketing responsibility for OnDemand accredited courses and SYFAT (line in `decisions.md`). Habib is also preparing a job posting for performance marketing. (Habib, mail "Prioritäten in der Vermarktung"; Tina Hoffmann, Teams, 12 Oct)

## 2026-10-07: team event station on OnDemand and SYFAT

The programme of the FOMF team event has a station B "OnDemand/SYFAT" run by Isgard and Marie, with Sina. What came out of it is not recorded. (Vanessa Schützl, mail "Vorbereitung für Teamevent / Infos zum Programm")

## 2026-10-05: SEO strategy for CME OnDemand pages missing

Daniela asked to prioritise Claneo's content analysis of the pages the first analysis left out, including CME OnDemand and Facharztvorbereitung pages, for which there is no SEO strategy yet; she could work on most of them without Engineering. The outcome of the jour fixe is not recorded. Separately, Platform PR #10240 (1 Oct) updated the SEO tags of the CME OnDemand page, which had more than one H1; whether it is merged is not recorded. (Daniela König, mail "AW: Finale Freigabe neue Fachgebiete-Seite"; GitHub PR #10240 notification)

## 2026-09-25: Mahyar joins the medical team meeting

Wafa told the medical team that the EB decided Mahyar develops the product and marketing strategy for OnDemand and SYFAT with the business owners, and that he joins their Thursday meeting in her place. Isgard asked whether to discuss only the OnDemand courses the following week. (Wafa and Isgard Eyberg, Teams medical team meeting chat)

## 2026-09-22: scope answered, product facts collected

Mahyar answered the scope questions: the revenue definition (in `decisions.md`), the medical team owns the content, no other team or docs exist, the content roadmap is probably in scope, marketing budget about €50k. fomf.de read: 8 courses on the product page, 8 to 60 CME, €395 to €790 single (two participant-type tiers), no member price; the membership "from €670" is priced just above a single 48-CME course at €640. Next: the last-12-months baseline, starting with the stand-alone order table. (Mahyar, session of 22 Sep)

## 2026-09-22: project set up

Mahyar took over the commercials of the On-Demand Accredited product from the Executive Board, outside his CTO role, with the goal of doubling revenue by Sep 2027; folder and brief created, sister project `../syfat/`. Starting facts from `../b2c-value-journey/` (data as of 21 Sep): accredited-led share of new B2C members 2% → 4% year over year, 9 to 12% in Apr, Jul and Aug 2026; 235 accredited-led members paid €150k first-year fees (€636 per member); 13% of members watch accredited content in their first 12 months; CME-led share of first-year fees 3% → 7%. (Mahyar, session of 22 Sep)
