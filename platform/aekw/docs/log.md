# ÄKW: log

Newest first. One entry per event or result. Decisions go in `decisions.md`, one line each. Each entry ends with who said it and where, in brackets. Summarise the source; the original stays where it is.

## 2026-12-08: board project set to Completed

Mahyar corrected the status of "Streaming cooperation" (P-CTO-275) from Canceled to Completed; done in Linear. The topic stays active. (Mahyar, session of 8 Dec)

## 2026-12-04: board project canceled

Mahyar asked to delete the board project "Streaming cooperation" (P-CTO-275); it does not need to stay on his list for now. The Linear connector cannot delete, so it was set to Canceled. Its two issues were already closed (CTO-46 Done, CTO-6 Canceled). (Mahyar, session of 4 Dec)

## 2026-11-30: no ÄKW validation exists yet

The learning-platform code (main, 30 Nov) has nothing ÄKW-specific; "medical chamber" appears only in the per-event CME attendance report. The Notion PRD "ÄK Wien" (not started) plans the check: OIDC client to ÄKW's Keycloak, ÄKW login or ID Austria, membership status checked at every login, group access for active regular members only, account created from ÄKW data at first access. It sends name, e-mail and ÖÄK number at every login, more than the minimal set in our prep; it also lists a "Partner Membership Verified" event by ÖÄK number in onboarding, and leaves KPJ verification open. (fomf-learning-platform; Notion PRD; session of 30 Nov)

## 2026-11-30: Vienna figures for the meeting

Raphaela asked Product for Vienna figures for Sina and Andreas; Vahid answered from Metabase: 5,322 registered doctors in Vienna, 407 with All Access B2C, 91 B2B, 1,334 without All Access but regularly engaged. Vienna means home address, so B2B is likely low; "regularly" is Vahid's own threshold. Added to the prep. (Raphaela and Vahid, Slack, 30 Nov 08:30 and 08:37)

## 2026-11-27: delivery dates in the documents

The tender documents set one delivery date: 01.02.2027. The contract (Beilage 1) says group membership starts 01.02.2027 (4.2) and the landing page must be implemented, live and accepted by then (7.5); the contract starts at the award (4.1). The implementation fee is invoiced after acceptance (10.5). The bid terms name "Auftragsbeginn 01/2027" and award in KW 49. Our concept v2, section 6, lists kick-off right after the award, a test environment, a joint test and ÄKW acceptance before 01.02.2027, "provided the award comes by 15 Nov"; the contract ranks above the concept (2.2). The answers of 11 Nov ask ÄKW for a test environment, test accounts and a technical contact at least six weeks before go-live. No other milestone dates exist. (SharePoint, `Sales Membership/Ausschreibungen/Ausschreibung Ärztekammer Wien/`; session of 27 Nov)

## 2026-11-27: prep for the Aufklärungsgespräch of 30 Nov

Breitenfeld set the Aufklärungsgespräch for Mon 30 Nov, 15:30, at ÄKW (Weihburggasse) with a Teams link; the meeting planned for 19 Nov fell through. Kröswang's agenda is six data-protection points: roles for KPJ access, data sent at SSO (data minimisation), minimisation for the 8 videos, deletion on leaving the Ärzteliste, roles for the FOMF account ("only for ÄKW purposes"), separation of ÄKW record and FOMF account. The six points restate the questions of 4 Nov that we answered on 11 Nov (1.1 to 1.6): our answers never named controller and processor, and on deletion and "only for ÄKW purposes" they contradict ÄKW's demand. Sina wants FOMF to bring its own demands: the FOMF account stays independent, marketing allowed. Internal prep call Fri 27 Nov, 13:00. Talking points in `docs/prep-2026-11-30-aufklaerungsgespraech.md`; their core proposal is two layers: ÄKW access as processing on ÄKW's behalf, FOMF account as FOMF's own contract with the doctor. (Kröswang, mail to Andreas forwarded 26 Nov "Fw: Termin ÄK-Wien, 30.11. 15 30h"; Sina and Andreas, Teams chat 17 and 26 Nov; session of 27 Nov)

## 2026-11-13: folder set up

Brief and log written from the memory note `aekw-tender` and a first search of Outlook and Teams. No Linear project exists for the delivery. Slack was not searched. (session with Mahyar)

## 2026-11-12: unofficial win

Andreas Eberl phoned Dr. Glaser on the evening of 11 Nov and reported that FOMF won the tender "Kooperation Lernplattform ÄK-Wien". The talks in ÄKW's Präsidialsitzung were hard and critical of FOMF; Dr. Glaser argued for our solution. The news is unofficial and not released, and Dr. Glaser asked that it is not passed on. (Andreas Eberl, Teams meeting chat, 12 Nov 08:27)

## 2026-11-11: clarification answers submitted

The answers to Breitenfeld's letter of 4 Nov went in by the deadline. Whether the signed protocol and the Registerauskunft für Verbände went with them is not recorded. (Mahyar, session of 13 Nov)

## 2026-11-05: answers prepared; protocol to sign

Mahyar decided the answers on login, accounts and data; they are in `decisions.md`. Sina forwarded Andreas Eberl's message: the protocol of the 27 Oct meeting needs Sina's signature, and the answers plus the Registerauskunft are due on 11 Nov. (Mahyar, session of 5 Nov; Sina, Teams 1:1 chat and his mail "ÄKW antworten")

## 2026-11-04: Breitenfeld asks for clarification

The "Aufforderungsschreiben" asks seven things, answer due 11 Nov through the portal: KPJ access without KPJ data at ÄKW; ÄKW's effort for SSO, joint logout and return to the ÄSP; whether the 8 monthly videos are personalised per specialty; which data is transferred and what happens when a doctor leaves the Ärzteliste; data only for ÄKW with no FOMF use or storage; merging with existing FOMF accounts; upgrade options with member discounts. (Breitenfeld, letter `ÄKW _Stream_-Aufforderungsschreiben-041126.pdf`)

## 2026-10-27: meeting at ÄKW

Sina was at the meeting at ÄKW at 15:00, with Mahyar on call. ÄKW later sent a protocol of it for Sina to sign. The concept v2 is in SharePoint. (Mahyar, session of 27 Oct; Teams group chat, 26 Oct)

## 2026-10-22: bid submitted

The bid went in through the portal before the deadline of 23 Oct, 10:00. Ute forwarded the submission record. (Ute Schellerer, mails "Abgabeprotokoll ÄK Wien" and "eAbgabe: Abgabeinformation zu dem Verfahren 256139-00")

## 2026-10-21: concept v2

The team's Word file became the master and was reworked into one "Implementierungs- und Integrationskonzept" with sections 1 to 7. Its decisions, including the wider iFrame, are in `decisions.md`. (Mahyar, session of 21 Oct)

## 2026-10-16: binding Q&A

Breitenfeld published the answers to bidders' questions: tracked completion with resume and no seek-to-end, knowledge test for e-learning, proven attendance for live, chat, questions and polls with up to 500 concurrent viewers per stream, the video formats, WCAG 2.0, content stored by the bidder, and ÄKW's approval for all our promotion. (Breitenfeld, `Bieteranfragen-161026.pdf`)

## 2026-10-12: Mahyar asked for the concept

Ute asked Mahyar to write the concept the tender requires under 3.4 and sent the link to all documents. Mahyar accepted a meeting "Kooperation Ärztekammer Wien/Ärzteportal ÄK-Wien-Schnittstelle FOMF IT"; its date and result are not recorded. (Ute Schellerer, mail "Claude soll das Konzept")

## 2026-10-08: direct line to ÄKW's IT

Sina asked whether Mahyar should hold off contacting ÄKW's CTO, since bidders may not talk to the client. Andreas Eberl answered that he had agreed the CTO-to-CTO talk with Dr. Glaser, that it must stay strictly confidential, and that he would pass on the number of ÄKW's head of IT once he was back from holiday on 12 Oct. (Sina and Andreas Eberl, mail thread "Ausschreibung ÄK Wien!")

## 2026-10-07: what the ÄSP is

Ute had prepared the tender documents, which build on our existing cooperation contract, and asked Mahyar to check points 6.1 to 7.5 of the requirement list. Andreas Eberl, after talking to Dr. Glaser: the Ärzte Service Portal is a new app ÄKW is building for Vienna's doctors. ÄKW does not want our content moved to its URL; it wants an embedded link from the ÄSP to fomf.at. (Ute Schellerer and Andreas Eberl, mail thread "Ausschreibung ÄK Wien!")

## 2026-10-05: tender published

Ute reported that the tender is out, with the bid due on 23 Oct. Wafa asked her to fill in the documents and bring them to Sina and him. (Ute Schellerer and Wafa, mail thread "Start Ausschreibung Ärztekammer Wien")
