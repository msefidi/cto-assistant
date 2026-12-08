# Google PSA: counsel's concerns vs. Google's answers

Maps each gap Prof. Risch-Kerst raised on the Google PSA (mail "AW: DRAFT version - PSA", 18 Nov 2026) to what Google answered (Stefanie Wonneberger, table in "Re: DRAFT version - PSA", 25 Nov 2026; Christian Putzar via Stefanie, "Re: FW: Proposal Commit _ FomF", 2 Dec 2026) and to what Google's standard terms already say. Built 2 Dec 2026. On 3 Dec 2026 it was checked against the Cloud Data Processing Addendum (CDPA, https://cloud.google.com/terms/data-processing-addendum, last modified 23 Oct 2025) and the GCP subprocessor list (https://cloud.google.com/terms/subprocessors, last modified 25 Nov 2026). Section numbers and wording are from those pages; Google's statements in mails are Google's claims.

**Google's position (2 Dec):** "we are unable to provide blanket assurances in advance". Which services and settings FOMF uses to meet its regulatory requirements is up to FOMF; the 25 Nov table gives examples. Steffi asks whether counsel has seen that table. As of 3 Dec it has not been sent to counsel.

Legend: **Terms** = covered by Google's standard terms (CDPA, Service Specific Terms, subprocessor list) · **Setting** = only a control FOMF must switch on, no contractual promise · **Policy** = Google policy or whitepaper, not a contract term · **Open** = neither answered nor in the standard terms.

## 1. Access ("Acquiring Knowledge")

| Counsel's concern | Google's answer or standard terms | Coverage |
|---|---|---|
| "Acquiring Knowledge" covers human access only, not automated processing, indexing, classification, telemetry or security scanning | Not addressed. CDPA § 5.2 instructs Google to process Customer Data "to provide, secure, and monitor the Services", so automated processing for those purposes is within the instructions; no carve-out | Open |
| No human access outside a documented exception process | CDPA § 7.1.2: staff and subprocessors access Customer Data "only as strictly necessary to comply with Instructions"; Appendix 2 § 2(b): need-to-know, limited number of authorised personnel. Access Approval as a setting | Terms (general) + Setting |
| No content classification that stores content or excerpts | Not addressed | Open |
| Admins have no clear-text access by default | Key Access Justifications with Cloud EKM; Access Approval | Setting |
| Customer key control / end-to-end encryption | CMEK / Cloud EKM (Workspace Client-side Encryption is a Workspace feature, not GCP) | Setting |
| All access logged and reviewed | Access Transparency (logs Google staff access); reviewing it is on FOMF | Setting |

## 2. Retention and deletion

| Counsel's concern | Google's answer or standard terms | Coverage |
|---|---|---|
| Retention periods | Customer-set retention and TTL policies | Setting |
| Backups | CDPA § 6.1: deletion "as soon as reasonably practicable and within a maximum period of 180 days" | Terms |
| Recovery systems, disaster-recovery copies | Not named; only through the 180-day rule | Terms (implicit) |
| Caches | Not addressed for GCP; a link to zero data retention for Gemini Enterprise (what it covers not stated) | Open |
| Support tickets | Retention not addressed. Subprocessor list: third-party support staff see Customer Data only if the customer shares it in a support case | Open |
| Log data | Cloud Logging bucket retention (FOMF's own logs, not Google's internal logs) | Setting (partial) |
| Deletion at contract end | CDPA § 6.2: recovery period up to 30 days, then deletion within 180 days at most | Terms |
| Proof of deletion | Not in the CDPA. Appendix 2 § 3(b) covers disk erasure verified by two validators, not a per-customer confirmation | Open |

## 3. Training and product improvement

| Counsel's concern | Google's answer or standard terms | Coverage |
|---|---|---|
| No training, product improvement | CDPA § 5.2 (processing only on instructions); Service Specific Terms § 18 (AI/ML training restriction). "Contractual by default, nothing to switch on" | Terms |
| No fine-tuning, benchmarking, product development, usage profiles | Not named separately; counsel to check whether § 18 covers them | Terms (check wording) |

## 4. Location and third-country access

| Counsel's concern | Google's answer or standard terms | Coverage |
|---|---|---|
| Where data is processed | Service Specific Terms (data location), data residency page; Org Policy resource-location constraint, Assured Workloads (EU) | Terms + Setting |
| Which Google companies have access | CDPA § 11.2 and Appendix 4 point to the public subprocessor list. It names every Google group company with activity and country. Group companies doing "Service Maintenance" (US, India, Israel, Brazil and others, all regions) "may require limited, authorized access to Customer Data e.g. to remediate technical issues" | Terms |
| Access from third countries | CDPA § 10.1: data "may be processed in any country where Google or its Subprocessors maintain facilities", subject to data-location commitments; Appendix 3: SCCs. Assured Workloads can restrict support to EU locations | Terms (transfer basis, not a ban) + Setting |
| Handling of government requests | Redirect to the customer, challenge overbroad or unlawful requests (whitepaper); not in the CDPA | Policy |
| Customer informed before disclosure | Covered only by the "redirect to the customer" policy | Policy |
| Technical and legal measures against foreign authorities | Hold keys outside Google (EKM) so Google cannot hand over readable data | Setting |

## 5. Audit, evidence and incidents

| Counsel's concern | Google's answer or standard terms | Coverage |
|---|---|---|
| Audit or evidence of implementation | CDPA § 7.5.1 (security documentation), § 7.5.2(a) (customer audit "if required under Applicable Privacy Law"; Google may charge its costs) | Terms |
| Audit reports | CDPA § 7.4 (ISO 27001, SOC 2 and SOC 3, audited every 12 months); Compliance Reports Manager | Terms |
| Information on actual accesses | Access Transparency (listed under access, applies here) | Setting |
| Naming the relevant subprocessors | CDPA § 11: public list with name, location, activity; 30 days' notice before a new one; objection only by terminating within 90 days; Google stays fully liable | Terms |
| Proof that each person with access is pledged | CDPA § 7.1.2(c): "all persons authorized to process Customer Data are under an obligation of confidentiality"; Appendix 2 § 4: personnel sign a confidentiality agreement. No proof per person | Terms (general, no per-person proof) |
| Notification of unauthorised access | CDPA § 7.2.1: notice "promptly and without undue delay"; § 7.2.2: nature, measures, recommended steps, contact | Terms |
| Support in investigating a security incident | CDPA § 7.1.4: security assistance, with "additional reasonable cooperation and assistance" on request; no specific investigation clause | Terms (general) |

## Found in the subprocessor list, not in counsel's list

For the AI services (Gemini platform, formerly Vertex AI; generative and agentic AI services) the list names third parties for two activities that involve human access:

- **Security Risk Detection** (e.g. PwC, Nemesys Insights; India, Mexico, US): "Human review of indicators of account compromise or abuse. The Subprocessor only accesses Customer Data of accounts suspected of compromise or abuse and access to Customer Data is limited to suspicious search terms."
- **Data Labeling** (e.g. Teleperformance, Uber, GlobalLogic; India, Kenya, Poland, US and others): "Human labelers apply labels to datasets submitted by Customer based on instructions provided by Customer." Per that wording it only runs on datasets FOMF submits for labelling.

Relevant if Eviplex uses Gemini on Google Cloud. The first is human access by a third party outside FOMF's control.

## Not part of counsel's list

- **Swiss PSA (Art. 321 StGB):** not offered under the online terms; only with an Enterprise Agreement (25 Nov).
- **One agreement for FOMF and Eviplex:** asked on 30 Nov, not answered.

## Count

29 concerns: Terms 15 (three only together with a setting, four general or implicit or to be checked), Setting only 7, Policy 2, Open 5. Open: automated processing outside "Acquiring Knowledge", content classification, caches, support-ticket retention, proof of deletion. Partly open: proof per person of the confidentiality obligation.

## Questions for counsel

1. Do the cited CDPA clauses plus the settings (Access Approval, Access Transparency, EKM, EU location), switched on and recorded in the TOMs, meet § 203 StGB, given Google gives no further assurances?
2. Are the five open points acceptable, or does any of them block the use?
3. Is the general confidentiality obligation of Google's staff and subprocessors (CDPA § 7.1.2(c)) enough, without proof per person?
4. Is the human abuse review by third parties for the AI services acceptable for Eviplex?
