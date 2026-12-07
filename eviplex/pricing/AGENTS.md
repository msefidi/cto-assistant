# Eviplex pricing

Prices and question quotas of the Eviplex B2C tiers (Free, Plus, Pro) in the EUR and CHF markets, monthly and yearly, and the Eviplex prices for FOMF All Access users. Mahyar (Eviplex PM) owns it and works it out with Wafa; started 25 Nov 2026 from their talk on lowering prices and quotas. It also covers the annual-payment pricing fix (CTO-16).

## Status

**As of 7 Dec 2026:** Reason for the change: in Germany the Plus price seemed too high; fewer questions in Plus and Free make a lower price possible. B2C prices and quotas are **decided** (table below) and published on a Notion page in FOMF Docs, not live. Live today: Plus €/CHF 39.99 / 459.99 with 150 questions, Pro €/CHF 72.99 / 859.99 with 300, Free 30. The 15 % yearly rule also settles the annual-payment fix (CTO-16). Free student package decided (Plus features, 50 questions, FOMF PJ/KPJ/WSJ), not built (EVP-1385). Go-live is planned before the campaign for B2C All Access users starts, unless the Executive Board or Anika object; B2C only, B2B prices unchanged. The mail telling them is drafted, not yet sent. How current subscribers are told is not settled yet.

- **Notion page:** "Eviplex Preise und Kontingente (B2C)" in FOMF Docs, since 7 Dec: https://app.notion.com/p/42f7afedf30981b8b0d1d8edcf9742a5
- **Next step:** send the mail to the Executive Board and Anika with a reply date; then update the Eviplex rows of "FOMF All Access" to the decided user prices (CTO-53). (Mahyar)
- **Then:** file the build as EVP product work (CTO-54) (Stripe prices per market, quota per market, Free 15, plan copy); plan how subscribers are told. (Mahyar)
- **Next date:** none set (CTO-53, CTO-54 unscheduled); go-live before the B2C All Access users campaign, date not recorded.
- **Waiting on:** Mahyar.

### Decided B2C prices (Mahyar, 7 Dec 2026)

| Tier | Market | Monthly | Yearly | Questions per month |
|---|---|---|---|---|
| Free | all | – | – | 15 (today 30) |
| Plus | EUR | €19.90 | €202.90 | 75 (today 150) |
| Plus | CHF | CHF 39.90 | CHF 406.90 | 150 |
| Pro | EUR | €72.90 | €742.90 | 300 |
| Pro | CHF | CHF 72.90 | CHF 742.90 | 300 |
| Student (FOMF PJ/KPJ/WSJ) | all | free | free | 50, Plus features |
| Anonymous (no account) | all | – | – | 3 messages (unchanged) |

- **Markets:** CHF is Switzerland and Liechtenstein; EUR is every other country (how billing assigns currencies), not only DE and AT.
- **Rules:** all prices end in .90; yearly = 12× monthly minus 15 %, rounded down to the next .90, so every yearly plan saves 15 %. Yearly plans get their questions monthly. Unused questions never carry over, neither month to month nor on a plan change.
- **Current subscribers:** monthly ones move to the new prices; yearly ones keep their plan until renewal, then renew at the new yearly price.
- **All Access users (DE/AT: Lite/Residency, Online, Hybrid):** 3 months free, then Plus €129.90 a year (was €299) or Pro €569 a year (unchanged). FOMF Free and Klinik users pay public prices. The PJ line is replaced by the free student package.

### Cost check (sessions with Mahyar, 25 Nov and 7 Dec 2026)

Assumption: 10 ct per question (Mahyar's figure, not yet sourced), every question of the quota used, VAT removed (AT 20 % for EUR as the worse case, CH 8.1 %), payment fees and fixed costs left out.

| Tier | Net / month | Max cost | Margin at full use | Break-even per question |
|---|---|---|---|---|
| Plus EUR monthly | €16.58 | €7.50 | €9.08 (55 %) | 22 ct |
| Plus EUR yearly | €14.09 | €7.50 | €6.59 (47 %) | 19 ct |
| Plus EUR yearly, All Access user | €9.02 | €7.50 | €1.52 (17 %) | 12 ct |
| Plus CHF monthly | CHF 36.91 | ~CHF 15 | CHF 21.91 (59 %) | 25 ct |
| Plus CHF yearly | CHF 31.37 | ~CHF 15 | CHF 16.37 (52 %) | 21 ct |
| Pro EUR monthly | €60.75 | €30 | €30.75 (51 %) | 20 ct |
| Pro EUR yearly | €51.59 | €30 | €21.59 (42 %) | 17 ct |
| Pro EUR yearly, All Access user | €39.51 | €30 | €9.51 (24 %) | 13 ct |
| Pro CHF monthly | CHF 67.44 | ~CHF 30 | CHF 37.44 (56 %) | 22 ct |
| Pro CHF yearly | CHF 57.27 | ~CHF 30 | CHF 27.27 (48 %) | 19 ct |

## Goal

Prices and quotas decided (done 7 Dec 2026), visible to everyone on a Notion page in FOMF Docs, live in Stripe and the backend quota, and the plan copy, CS wording and `../AGENTS.md` updated. Current subscribers told. Date not set.

## People

| Who | Role here |
|---|---|
| Mahyar | Eviplex PM; owns pricing and this topic |
| Wafa (Wafa Enayati) | Co-founder; decides prices and quotas with Mahyar; drives B2B and partners |
| Raphaela | Head of Customer Support; needs the new quota wording |
| Shadi, Anika Kröll | Brand owners; sign off the changed plan copy |

## Open points

- Build: Plus needs 75 questions in EUR and 150 in CHF, but today the quota hangs on one Stripe price that holds both currencies. Needs separate Stripe prices per market or a quota per currency; to file as EVP product work. (owner: Mahyar, EVP team)
- How current subscribers are told, and whether halving the Plus EUR quota for current monthly subscribers needs notice or a right to cancel under the terms of use (Habib owns them). (owner: Mahyar, later)
- Klinik+ (group membership, B2B) shows Plus at €249–299 a year on "FOMF All Access"; not covered by the B2C decision. (owner: Mahyar)
- CH All Access users: the page has no CHF terms; for now they pay public prices. (owner: Mahyar)
- Student package: which FOMF data marks a PJ, KPJ or WSJ student, and when access ends. To settle in EVP-1385. (owner: EVP team, Mahyar)
- The 10 ct per question: is it the average over all questions, and do heavy users cost more? Source it from the cost metrics. The All Access user Plus (17 % margin at full use) is the first tier to turn negative if it is higher. (owner: Mahyar)
- Free at 15 instead of 30: its effect on conversion is unknown. (owner: Mahyar)
- Plus EUR (€19.90, 75 questions) sits next to the Romania partner assumption of €14.90 with 75 (`../partnermodell/`). Keep the two consistent. (owner: Mahyar)
- Notion page: the sections Regeln, Bestehende Abos and "Was sich ändert" were removed by someone after creation; restore them or leave them out? (owner: Mahyar)
- No in-app purchase code in the meviq repo (25 Nov 2026), so no App Store / Play Store cut assumed (CTO-15). (owner: Mahyar)

## Rules

- The decided B2C prices and quotas go on the Notion page in FOMF Docs once Mahyar approves it; nothing else leaves this folder. The cost per question, margins and member economics stay here, never on a Linear issue or in external tools.
- Prices are true only in Stripe and the backend billing plan registry; never quote a live price from this file.
- Once decided, change these together: Stripe, `chatConfig.quota` in the meviq backend, the plan copy in `web/shared-ui/pricing/plan-content.ts` (the "+500 % / +1.000 %" lines), the CS rulebook in Notion, the pricing page (`web/marketing/app/[locale]/pricing/`, also for the student package), the Eviplex rows of Notion "FOMF All Access", `../AGENTS.md` (Tiers) and `../knowledge/support.md`. The code changes land in the meviq repo as EVP product work.

## Source map

Where this topic lives outside this folder. A catch-up searches every row.

| Where | What to search or open |
|---|---|
| Outlook | Search `Eviplex Preis`, `Preisänderung`, `Kontingent`, `Wafa`. None found yet. |
| Teams | Mahyar's 1:1 chat with Wafa; search `Preis`, `Kontingent`, `Eviplex`. Not searched yet. |
| Slack | none |
| SharePoint | Sales Membership › Preislisten GMS › "2025_08_Staffelpreise GMS DE-AT-CH inkl. Klinik-Modell.xlsx" (Eviplex block, hospital prices). The proposal spreadsheet from 25 Nov: location not recorded (screenshot in the session only). |
| Notion | FOMF Docs "Eviplex Preise und Kontingente (B2C)" (https://app.notion.com/p/42f7afedf30981b8b0d1d8edcf9742a5); "FOMF All Access" (Eviplex terms for members per tier); Eviplex CS rulebook "Eviplex – Customer Support: Zuständigkeiten, Abläufe & verbindliche Aussagen". |
| Linear | Board project "Eviplex pricing" (private team cto-assistant), with issues CTO-53 (All Access page), CTO-54 (file the build), CTO-37 (Stripe check, settle with Wafa), CTO-16 (annual payments) and CTO-15 (selling outside the app stores). Product work in team EVP: EVP-1385 (student package; Backlog, assigned to Mahyar). |
| Other | Stripe (live prices); meviq repo: `chatConfig.quota`, `web/shared-ui/pricing/plan-content.ts`; eviplex.com pricing page. |

## Files

| File | What |
|---|---|
| `docs/decisions.md` | Every decision, one line each, newest first |
| `docs/log.md` | Dated record of events and results, newest first |
