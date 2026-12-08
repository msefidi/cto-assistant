# Eviplex discovery

User research and discovery for Eviplex: interviews, usability tests, surveys and data looks with physicians (and students) who use or could use Eviplex, so the roadmap rests on what users do and need. Mahyar (Eviplex PM) owns it; opened 4 Dec 2026. Each research item or idea is one Markdown file in `items/`; none goes on the board as an issue.

## Status

**As of 8 Dec 2026:** No research questions, participant groups or sessions are set yet. One item exists: `items/first-questions.md` (the first questions and who to talk to). Mahyar has the ball.

- **Next step:** fill in `items/first-questions.md`, then add one file per planned session (Mahyar).
- **Next date:** none.
- **Waiting on:** nobody.

## Goal

A steady rhythm of user research for Eviplex whose findings land in the EVP roadmap. No end date: the topic runs as long as Mahyar is Eviplex PM. What "enough" looks like (sessions per month, which groups) is to be set in `items/first-questions.md`.

## People

| Who | Role here |
|---|---|
| Mahyar | Eviplex PM; owns discovery, plans and runs sessions |
| Shadi, Bardia | Designers; may join or run usability sessions (not confirmed) |
| Max | Medical lead; may help reach physicians and judge clinical questions (not confirmed) |
| Raphaela | Head of FOMF Customer Support; support tickets as a research source (not confirmed) |
| Anah, Ehsan | Data engineering, data science; usage data from Mixpanel (not confirmed) |

## Open points

- Which questions come first, and which user groups to recruit (active, churned, Plus/Pro payers, students, hospital physicians). (owner: Mahyar, `items/first-questions.md`)
- How to recruit and contact users: consent, which channel (in-app, email via Customer.io, Support), incentives. Eviplex GmbH is the GDPR controller, so research contact must fit its privacy notice; check with Felix Dümpert (DPO) before the first outreach. (owner: Mahyar)
- Where notes and recordings live (SharePoint folder or Notion), so personal data stays out of this repo and Linear. (owner: Mahyar)

## Rules

- Every research item or idea (a question, a session, a test, a synthesis) is one file in `items/`, named in kebab-case. It starts with what it is, its state (idea, planned, done) and a date if one is set. No `CTO` issues for discovery work (Mahyar, 8 Dec 2026).
- Participants' names, contact data, recordings and quotes that identify someone stay out of this repo and out of Linear; keep them in the agreed FOMF/Eviplex store and refer to participants by a code (P01, P02 …).
- Findings in this folder are anonymised summaries.
- Product work that comes out of a finding goes to team EVP (usually track "Product research and UX"), not to `CTO`.
- Wording to users follows the Eviplex claims rules (`../knowledge/claims-and-legal.md`); outreach to users is in German.

## Source map

Where this topic lives outside this folder. A catch-up searches every row.

| Where | What to search or open |
|---|---|
| Outlook | Search `Eviplex Interview`, `Nutzerbefragung`, `Feedback Eviplex`. None yet. |
| Teams | Eviplex weekly chat; search `Interview`, `Nutzer`, `Feedback`. None yet. |
| Slack | #triage-eviplex (user complaints and feedback). |
| SharePoint | none yet |
| Notion | Eviplex/Meviq teamspace › 01 - Product (CS page, KIS research). |
| Linear | Board project "Eviplex discovery" (private team cto-assistant), without issues. Product work in team EVP, track "Product research and UX". |
| Other | Mixpanel (usage, see `../knowledge/analytics.md`); Customer.io workspace Eviplex (user emails). |

## Files

| File | What |
|---|---|
| `docs/decisions.md` | Every decision, one line each, newest first |
| `docs/log.md` | Dated record of events and results, newest first |
| `items/` | One file per research item or idea |
| `items/first-questions.md` | The first discovery questions and the groups to talk to |
