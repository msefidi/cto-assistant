# ÖKG: partner courses from medical societies

The Österreichische Kardiologische Gesellschaft (ÖKG) would host a course on fomf.at, and FOMF and the ÖKG would split the revenue 50/50; Sina also wants to run societies' Jahrestagung digitally and offer each society a combined All Access package. Sina and Anya Hubmayer want to do this. Mahyar is to write the concept: one model that works for the ÖKG and for any other society. Started 19 Nov 2026. Anya has been in contact with the ÖKG since Aug 2026 about patronage, and the ÖKG wants a say in the content, possibly from 2027.

## Status

**As of 25 Nov 2026:** Concept v0.2 is in `docs/konzept.md` (German, draft). Mahyar promised Sina the concept (B2B marketplace with the ÖKG) by 26 Nov (CTO-31). It offers societies three levels: a partner course, the digital Jahrestagung and a society All Access package, and takes in Sina's ideas of 19 Nov. Sina, Anya and the ÖKG have not seen it. Nothing is decided. Which ÖKG course this is, the size of its Jahrestagung and its member count are unknown.

- **Next step:** Mahyar goes through v0.2 with Sina and Anya; they settle open decisions 1–3 in the concept (meaning of the €50–100k, which levels to offer the ÖKG, package variant).
- **Next date:** 26 Nov 2026, concept due to Sina
- **Waiting on:** Mahyar (meeting with Sina and Anya)

## Goal

A signed pilot with the ÖKG in 2027 that is worth at least the €50–100k Sina named (its unit is still open) and in which neither side earns less than today (the ÖKG's net from the course today; FOMF's own cardiology courses in AT) and FOMF gains participants and All Access members. After the pilot, the same rules become the standard offer for other societies: one framework contract and a terms sheet per partner.

## People

| Who | Role here |
|---|---|
| Mahyar | Writes the concept and the economics |
| Sina (in Outlook and Teams: Martin S. Taheri) | Co-founder. Drives the deal with Anya; is an internist and cardiologist himself |
| Anya Hubmayer | Event Unit AT, cardiology events (Kardiologie Update Refresher Wien, WebUp Experten-Forum Kardiologie). Her contacts at the ÖKG are Prim. Altenberger and Dr. Scherr |
| Dr. Johann Altenberger | Scientific lead of FOMF's Kardiologie Update Refresher Wien |
| Dr. Scherr | President of the ÖKG. Patronage only if the society takes part in the content |
| Felix Dümpert | Data protection officer (data sharing with the ÖKG) |

## Open points

- Go through concept v0.2 with Sina and Anya and settle its open decisions. (owner: Mahyar)
- Which ÖKG course this is, and its participants, prices and costs today. (owner: Anya)
- What Sina's €50–100k means: per year or per society, FOMF's share or total revenue. (owner: Mahyar with Sina)
- The ÖKG's Jahrestagung (participants, ticket and sponsoring revenue, how it is run today) and the ÖKG's member count. (owner: Anya)

## Rules

- Documents for Sina, Anya and the ÖKG are in German.
- Revenue shares, rates and the ÖKG's figures stay in this folder, not on the board issue.
- Participant names go to the ÖKG only with the participant's consent at booking.

## Source map

| Where | What to search or open |
|---|---|
| Outlook | Search `ÖKG`, `Kardiologische Gesellschaft`, `Scherr`, sender hubmayer@fomf.org. Nothing found yet (19 Nov 2026) |
| Teams | Search `ÖKG OR Scherr OR Altenberger`, sender Anya Hubmayer or Martin S. Taheri. Nothing on the deal found yet |
| Slack | none |
| SharePoint | none yet |
| Notion | Event Unit DACH / Überblick Fachbereiche DACH / "Kardio" (https://app.notion.com/p/3567afedf309801d8cffc89c43e8f770): patronage talks with the ÖKG, ÖKG annual meeting dates, ~1,000 cardiologists in AT |
| Linear | Board project "Society partnerships (ÖKG pilot)" (private team cto-assistant), with issues CTO-31 (concept to Sina by 26 Nov) and CTO-45 (go through it with Sina and Anya); no product project |
| Other | BigQuery `fomf-dl`, `analysis.fct_course_bookings`, see `sql/kardio-at-baseline.sql` |

## Files

| File | What |
|---|---|
| `docs/konzept.md` | The concept (German), now v0.2: three levels, rules, open decisions. Edit in place; git keeps earlier versions |
| `sql/kardio-at-baseline.sql` | Baseline of FOMF's cardiology refreshers (bookings, member share, money) and AT reach |
| `docs/decisions.md` | Every decision, one line each, newest first |
| `docs/log.md` | Dated record of events and results, newest first |
