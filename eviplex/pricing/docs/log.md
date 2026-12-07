# Eviplex pricing: log

Newest first. One entry per event or result. Decisions go in `decisions.md`, one line each. Each entry ends with who said it and where, in brackets. Summarise the source; the original stays where it is.

## 2026-12-07: Mail to the Executive Board and Anika drafted

German mail drafted in the session, not sent from here: the reason (Plus seemed too high in Germany), Wafa and Mahyar agreed it, not live yet, goes live before the campaign for B2C All Access users unless someone objects by a reply date still to set, B2C only with B2B prices unchanged, Notion link, website plan copy adjusted at go-live (to Anika). (Mahyar, session; to Wafa, Sina, Habib, Erfan, Anika Kröll)

## 2026-12-07: B2C prices published in Notion

Page "Eviplex Preise und Kontingente (B2C)" created in FOMF Docs (German, no costs or margins), status "beschlossen, noch nicht live". VAT wording left out. Afterwards someone removed the sections Regeln, Bestehende Abos and "Was sich ändert" and the page icon; not restored, open whether on purpose. (Mahyar, session; https://app.notion.com/p/42f7afedf30981b8b0d1d8edcf9742a5)

## 2026-12-07: B2C prices settled

Why: in Germany the Plus price seemed too high, so Plus and Free get fewer questions to make a lower price possible. Mahyar settled prices, quotas, the 15 % yearly rule, the move of current subscribers and the All Access member prices (decision lines of 7 Dec). The yearly rule is also the fix CTO-16 asked for. At 10 ct per question and full use, the thinnest public tier is Pro EUR yearly (42 % margin); the All Access member Plus at €129.90 keeps 17 %. Tables in the brief. (session with Mahyar)

## 2026-12-07: What is live, and what the build needs

- Live on api.eviplex.com: Plus €39.99 / €459.99 and Pro €72.99 / €859.99, the same numbers in CHF; 150 and 300 questions; Free 30. The yearly plans save only 4 % (Plus) and 2 % (Pro) against 12× monthly.
- CHF applies only to Switzerland and Liechtenstein; every other country pays EUR.
- One Stripe price per tier and interval holds EUR and CHF as currency options, and the quota hangs on that price (`BILLING_PLANS`). A Plus quota of 75 in EUR and 150 in CHF needs separate Stripe prices per market or a quota per currency: EVP product work.
- Notion "FOMF All Access": members pay Plus €299 a year after 3 free months (Lite/Residency, Online, Hybrid), €249–299 (PJ, Klinik+), Pro €569; FOMF Free and Klinik pay public prices; no CHF terms.

(session with Mahyar; api.eviplex.com `/v1/billing/plans`; meviq `origin/main`; Notion "FOMF All Access")

## 2026-11-27: Student package details settled

Mahyar settled the open points (decision line of 27 Nov). The in-app pricing page already shows the All Access offer as a block above the plans (`FomfBenefitOffers` in `pricing-page.tsx`); the student package is to follow that pattern. Filed as EVP-1385 (Backlog, assigned to Mahyar); it states the student quota, since the team builds it. (Mahyar, session; meviq `origin/main` 27 Nov)

## 2026-11-26: Student package decided

A free Eviplex package for students enrolled in a FOMF PJ, KPJ or WSJ programme, with 50 questions per month, is to appear on the pricing page. The meviq backend already grants tiers from outside Stripe (FOMF group entitlement provider, access grants), so a student tier can follow that path; the pricing page today shows only Free, Plus and Pro from `plan-content.ts`. (Mahyar, session; meviq `origin/main` 26 Nov)

## 2026-11-26: Topic opened

Opened from board task CTO-30 ("Follow up on the Eviplex price change", created 25 Nov, due 27 Nov); CTO-16 ("Fix the pricing of Eviplex for annual payments", from Todoist, 12 Nov) became its sub-issue. Neither issue had comments. (session with Mahyar)

## 2026-11-25: Cost check of the proposal

At 10 ct per question with the whole quota used, every tier keeps a margin of 42–59 % of the net price; the lowest break-even is Pro DE/AT yearly at 17 ct per question. Tables in the brief. No in-app purchase code in the meviq repo, so no app-store cut assumed. (session with Mahyar)

## 2026-11-25: Proposal from the talk with Wafa

Mahyar and Wafa discussed lower prices and quotas: Free from 30 to 15 questions ("not such a big deal"), Plus DE/AT €19.90 / €199.90 with 75 questions, Plus CH CHF 39.90 / 405.90 with 150, Pro DE/AT €72.90 / €742.90 and Pro CH CHF 72.90 / 742.90 with 300. Not decided. (Mahyar, spreadsheet screenshot in the session)
