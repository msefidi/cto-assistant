# Platform: sub-processors

Third parties that process personal data for the learning platform and for B2B/sponsor contacts. Built on 1 Dec 2026 for the Madrigal DPA (`../pharma-msa/`) from a scan of `fomf-code/fomf-learning-platform` (README integration table, service configs, external hosts) and a read-only `gcloud` check. It is meant as the reference for every later customer DPA; Felix Dümpert (DPO) should own it in the platform's processing register once that is final.

Not verified yet: the contracting legal entity, address and contact person for each vendor (Annex III of a DPA asks for them; take them from our DPA with each vendor), and the processing location where marked "?".

## A. Contact and project data of business partners

| Service | Purpose | Location |
|---|---|---|
| Microsoft 365 | Mail, Teams, SharePoint; Entra ID login for staff | EU? |
| HubSpot | CRM, marketing and transactional mail (SMTP `smtp-eu1.hubapi.com`) | EU data centre |

## B. Platform user accounts (fomf.de, .at, .ch)

| Service | Purpose | Location |
|---|---|---|
| Google Cloud | Hosting (GKE), databases (Cloud SQL), storage, Pub/Sub, BigQuery analytics | europe-west3 (Frankfurt), checked 1 Dec 2026 |
| Vercel | Frontend hosting and delivery (Next.js) | ? |
| DataStax Astra | Cassandra database for learning progress, certificates, CME points (`content-progress-service`) | ? |
| Datadog | Logs and monitoring | EU |
| Mailchimp Transactional (Mandrill) | Transactional mail from booking, membership, content, partner services | ? |
| Vimeo | Video hosting and playback | ? |
| Wowza | Livestream delivery (`booking-service`) | ? |
| Segment | Usage analytics, consent-gated | ? |
| Google Tag Manager / Analytics | Web analytics, consent-gated | ? |
| Usercentrics | Consent management | ? |
| Sentry | Error tracking, frontend and mobile app | ? |
| Anvil | PDF generation (`booking-service`, `file-management-service`) | ? |
| Momentus (Ungerboeck) | Event management, receives bookings | ? |
| DocCheck | Optional login for health professionals | ? |
| Retool | Internal back office on the platform backend | ? |
| Metabase | Internal reporting on BigQuery | ? |
| Stripe, PayPal | Payments, only for users who buy | ? |
| Bundesärztekammer EIV | CME point reporting to the Ärztekammer (public body, likely not a processor) | DE |

Not listed because they handle no user data as far as the scan shows: Elastic Cloud (content search only), DatoCMS (CMS content), OpenAI / Gemini / Langfuse (lecture video processing in `media-processor-service`), T2M (short links).

The public privacy policy (fomf.de/datenschutz, read 1 Dec 2026) names none of section B except Google Analytics; it is out of date.
