# Stripe: account team, terms and product options

FOMF and Eviplex both take payments through Stripe. The companies and their Stripe accounts stay separate; one account team covers both. Nothing is in motion: this file holds what to know when we come back to Stripe. Rates are commercial terms: keep them off Linear.

Source: intro call on 19 Nov 2026 and the follow-up mail "FomF <> Stripe: Follow-up" from Fenja Butterweck to Mahyar, 20 Nov 2026 (Outlook). First contact: Mara Miethke, "FomF <> Stripe - Erstes Kennenlernen", 16 Oct 2026.

## Account team

| Person | Role | Contact |
|---|---|---|
| Fenja Butterweck | Account Executive; central contact for FOMF and Eviplex (Eviplex account moved to her, 20 Nov 2026) | fenja@stripe.com |
| Mara Miethke | Development Representative; set up the first call | marathonian@stripe.com |

For Tax, Invoicing or Billing, Fenja brings in Stripe experts on request.

## Payment rates (as of 20 Nov 2026)

| Currency | Rate |
|---|---|
| CHF | 0.60 % + CHF 0.11 |
| EUR | 0.60 % + EUR 0.11 |
| GBP | 0.60 % + GBP 0.10 |

Fenja calls these already very good and advises against renegotiating them on their own; she offers to review the whole package once one of the products below becomes concrete.

## How we use Stripe today (as Stripe understood it)

- **Single course bookings:** the invoice is made in FOMF accounting and paid outside Stripe.
- **Swiss account:** Revenue Recognition is already switched on, not set up or used.
- **Eviplex:** uses Stripe managed subscriptions; Eviplex prices live in Stripe (see `../../eviplex/AGENTS.md`, Tiers).

## Options Stripe proposed

| Product | What it would do for us | When it matters |
|---|---|---|
| [Invoicing](https://docs.stripe.com/invoicing) | Create course-booking invoices and collect payment on a Stripe-hosted page (card and other methods) or by charging a saved method; [reminders, collection and retries](https://docs.stripe.com/invoicing/automatic-collection). A Swiss QR bill is needed only if bank transfer stays a payment route. Stripe offers a technical review of our Swiss flow. | Automating the manual invoice process |
| [Tax](https://docs.stripe.com/tax) | Tax calculation from customer location and [tax ID](https://docs.stripe.com/tax/invoicing/tax-ids), reverse charge where it applies | Growing B2B business |
| [Sigma](https://docs.stripe.com/data/sigma) | SQL reports on Stripe data in the dashboard | Only once most invoice payments run through Stripe; today the data is incomplete |
| [Revenue Recognition](https://docs.stripe.com/revenue-recognition) | Revenue recognition reporting; joint set-up session on request | When FinOps becomes a priority |
| [Billing](https://docs.stripe.com/billing/subscriptions/overview) + [Revenue Recovery](https://docs.stripe.com/billing/revenue-recovery) | Scale Eviplex subscriptions; smart retries and automated dunning for failed payments. Long term, Billing could replace parts of FOMF's own subscription logic | Eviplex growth; any rework of FOMF memberships |

## What Stripe took from the call

FOMF is growing its B2B business, focuses on automation and has plans for Eviplex. Mahyar said FinOps is not the top priority now.
