# Eviplex: positioning

How Eviplex is positioned and sold. The wording itself (messages, voice, claims) is in meviq `brand/README.md`; quote it from there. This file holds what that book does not: markets, channels, competitors and the MDR line.

## Core message

> Eviplex, entwickelt für ärztliche Berufsgeheimnisträger, ermöglicht eine KI-gestützte Analyse internationaler Leitlinien und aktueller Studien für evidenzbasierte Antworten im medizinischen Alltag und bietet darüber hinaus themenbezogene FOMF Expertenvorträge an.

Promise on the website: „Evidenzbasierte Antworten in Sekunden – für Praxis und Klinik." Full message table and voice rules: meviq `brand/README.md`.

## What sets it apart (as published)

- Only released, validated sources, no free web search: 60,000+ international guidelines and curated current studies.
- FOMF expert lectures matched to the question, "a benefit exclusive to Eviplex".
- Built for physicians bound by professional secrecy (§ 203 StGB) and GDPR-compliant; Plus and Pro are the § 203 tiers.
- "Powered by FOMF", Europe's largest provider of continuing medical education.

Compare by category only (klinische Wissensportale, internationale KI-Tools, generische Chatbots), never by brand name, in anything published.

## FOMF proof points used in decks

- „Europas größter Anbieter für ärztliche Fortbildung mit über 85.000 Kursteilnahmen jährlich" (website, brand book).
- Company figures only from the Notion page "FOMF in Zahlen" (updated 15 Jan and 15 Jul; as of 15 Jul 2026: 140,000+ registered users, 13,500+ paying members). The UAE deck (Oct 2026) also used 3,200+ speakers (Mahyar's figure) and 60+ scientific board members; the website boards count DE 49, AT 14, CH 5, so don't write "tens per country".

## Markets

| Market | What holds |
|---|---|
| Germany, Austria | Home markets; the Google PSA covers DE and AT (signed 24 Nov 2026) |
| Switzerland | B2B to hospitals (Hirslanden Zürich asked, Oct 2026). EU hosting only, no Swiss-hosting offer; cantonal DPOs may ask for Swiss servers. Art. 321 StGB is not covered by Google until an Enterprise Agreement PSA exists. See `claims-and-legal.md`. Guidelines are weighted by the user's country (from the FOMF account): for CH users Swiss first, then DE, EU, FR; international ones in a separate comparison (live since 30 Nov 2026, EVP-1353). About 460 CH-tagged guidelines, mainly SGInf, SGPP, SGGG, ORL-HNO, Neonet and Onkopedia; **no mediX** and no Swiss hypertension guideline (index checked 1 Dec 2026). |
| Romania | Through the partner Medichub (referral of doctors), see `../partnermodell/` |
| UAE | One contact (Oct 2026). The deck offered regional and in-country hosting and made no UAE compliance claims, see `claims-and-legal.md` |

## Channels

- **Self sign-up** by physicians, with EFN.
- **FOMF All Access members:** Eviplex Free is included in every All Access tier, and Plus and Pro come on member terms per tier (the "FOMF All Access" page has them; quote from there). Plus is cross-sold to them (Linear project "Cross-selling of Eviplex Plus to FOMF All Access users"). Check the current offer terms in that project before quoting them.
- **B2B hospitals:** Wafa, with Benignia for Switzerland. The CH pitch and fact sheet are in SharePoint eng › 09-Eviplex/Marketing Planung/03_Pitches/Eviplex final.
- **Partners:** Medichub (Romania, referral) and Webop (surgery video platform: referral, hospital sales or introductions). Commission model and contract in `../partnermodell/`; partners never sell, price or hold customer data.
- **FOMF sales, events and CS staff** answer questions at events; give them the agreed wording (e.g. the upload answer in `claims-and-legal.md`).

## Competitors and integrations

From the KIS/PVS research of 30 Oct 2026 (Notion Meviq › 01 - Product › "KIS and PVS integration – research", https://app.notion.com/p/4097afedf30981379495fc8325403caa; Linear EVP-1316):

- **Prof. Valmed** (CE class IIb) is the main rival in clinical systems: in medatixx's CDSS interface (Nov 2025) and Telekom iMedOne (Aug 2026).
- **AMBOSS** in tomedo is a lookup only; no exclusivity was found.
- Partner candidates: medatixx HealthHub (bookable "medical research tools" slot), T2med for a fast pilot, avelios for hospital systems.
- **AlpineAI** (AlpineAI AG, Davos; "SwissGPT") is the benchmark for data protection in Swiss practices and hospitals: Benignia was told it is "setting the standard", and a practice group with 120+ doctors would adopt Eviplex if its data protection matched AlpineAI's (Benignia, Teams, 17 Nov 2026). AlpineAI is a general AI workspace, not an evidence tool. It offers chat, assistants built on your own documents (PDF upload), Swiss-German transcription, and connectors to Swiss practice systems. It runs its own models (Mistral Large 3, open source) on its own hardware in Swiss data centres, holds ISO 27001 and VDSZ certification, has a professional-secrecy addendum, and sells Swiss HealthAssist with HIN. It has no curated guideline or study base. Prices are CHF 80–90 per user per month. (alpineai.swiss, read 18 Nov 2026)
- **OpenEvidence** (US) is an AI evidence tool for physicians, with full access limited to healthcare professionals. Its answers draw on NEJM, JAMA, Nature, Cochrane and NCCN, with inline citations. Since 15 Nov 2026 it also reaches patients: it powers Apple's **"Apple Health AI Usage Study"**, a free iPhone research app, US only. Up to 200,000 adults (21+, iPhone 15 Pro or later, iOS 26) ask health questions in text, may share HealthKit data (resting heart rate, sleep, activity, lab results) for personalised answers, and rate the answers. The study runs over 12 months and measures trust, understanding and how the answers help people prepare for doctor visits. Identifying data is removed before a question reaches OpenEvidence, which deletes it within 24 hours and does not train on it (per Apple). The app is "not a diagnostic tool" and gives no treatment advice. Nothing was said about countries outside the US or about FDA status. (TMN, Arne Bendixen, mail to Anika and Habib, 30 Nov 2026; ABC News and BornCity, read 30 Nov 2026)

## The MDR line

- Integrating into a KIS or PVS does not trigger the MDR on its own. Launching Eviplex from a practice system with a search term and no patient data (the AMBOSS-in-tomedo model) stays outside it.
- Reading patient context makes Eviplex a medical device (class IIa or IIb). The Plus/Pro Patient Context feature may already be close to that line; it is handed to the Linear project "MDR assessment" (P-EVP-245).
- Once patient data is processed in the cloud, § 393 SGB V asks for a C5 attestation (or ISO 27001 plus a remediation plan as a bridge), subprocessors included. OpenAI's C5 status is not known.

## Not written down yet

- Positioning per segment (practice vs hospital, specialist vs assistant doctor) and per market.
- The pricing logic behind Free, Plus and Pro.
- A competitor overview beyond the KIS research.
- What Eviplex offers the physician whose patient arrives with a cited AI answer (open discovery question since the Apple/OpenEvidence study, Nov 2026).
