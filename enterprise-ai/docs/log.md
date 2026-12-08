# Enterprise AI platform: log

Newest first. One entry per event or result. Decisions go in `decisions.md`, one line each. Each entry ends with who said it and where, in brackets. Summarise the source; the original stays where it is.

## 2026-11-28: Langdock has no design system

Checked in the docs: there is no workspace brand definition that generated outputs follow, the way Claude's design systems do. The closest pieces: **file templates** (.pptx/.potx/.docx/.dotx/.pdf in the Library; new files take the template's layout, fonts and colours; shareable with the workspace by an admin, attachable to an agent; need Skills enabled), **workspace-mandated Skills** (up to 8, text instructions such as brand tone, regular chats only), the **company description** (text context, regular chats only) and workspace **branding** (styles the Langdock interface, not the outputs). Nothing documented for HTML apps or code-editor output, or for images. Not read: PowerPoint add-in ("your company's design"). (Claude, session with Mahyar; docs.langdock.com: library/file-templates, guides/library/presentation-templates, skills/workspace-skills, admin/workspace)

## 2026-11-27: Andreas's Langdock minus points checked

Checked against Langdock's docs and pricing page:
- **Confirmed:** app code is changed only through chat. Core shares an app with at most 5 people, and Work shares it without limit. Apps use each user's own connection. App analytics give totals only. open_url fetches a page as text (3 calls per turn), and no browser agent is documented.
- **Partly wrong:** workflows are not extra by default. Core includes 2,500 runs a month and Work 10,000. The add-on is €449 (40k runs) or €999 (100k), per workspace per month on annual billing, and model usage comes on top. Agents can run with a preselected connection, and API-key connections can be shared with the workspace, so prepared data works through an agent, not an app.
- **Not documented:** the 32-call limit, the HubSpot warning (it matches HubSpot's rule for unverified apps; an admin can set FOMF's own OAuth client) and the minor glitches. Apps are in early access.

(Andreas, to Mahyar; Claude, session with Mahyar; docs.langdock.com, langdock.com/pricing)

## 2026-11-27: ChatGPT Enterprise checked before applying

Mahyar wants to apply through OpenAI's sales form and name the existing API Enterprise Agreement (org ID). OpenAI's own pages: EU data residency at rest (EEA + Switzerland) and EU inference residency for Enterprise at no extra cost, but only for new workspaces and after approval by sales; Apps, MCP and web search fall outside residency. Retention is admin-set, deleted chats go within 30 days; zero retention exists only for the API. No training by default, DPA by form, SOC 2 Type 2; no ISO named. Agents "ChatGPT Work" and Codex; SharePoint and Outlook named, no connector list. No public price; third-party sites report about 150 seats minimum and about $60 per seat per month (unconfirmed). Nothing public on combining the API agreement with Enterprise. (Claude, session with Mahyar; openai.com/enterprise-privacy, help.openai.com article 9903489, chatgpt.com/pricing)
## 2026-11-27: Guide moved into the Langdock field

The pointer costs about 10 seconds per chat for one Notion read. Mahyar weighed that against the page being visible to everyone in Notion and moved the guide into the field for now. Version 2 is 2,900 characters of Markdown: who we are, the six pages as links with what each settles, and the instructions; the text lives only in the Langdock field, not in the repo. Not yet pasted or tested; untested is whether the model opens a page linked in the field itself. (Mahyar, session with Claude)

## 2026-11-26: Dry test set up for an organisation-wide guidance page

Mahyar wants the Langdock field "Company context" to point to one guidance page in Notion that every chat follows. Langdock's docs (vendor claims) say the field is text of up to 10,000 characters, sent with regular chats but not with Agents or Projects. They do not say whether the model opens a linked Notion page without being asked; Notion is connected per user. The documented way to reach every member is a workspace-mandated Skill ("Apply for all members", at most 8, regular chats only), which can carry an integration. A Notion test page with a codeword exists in the FOMF teamspace under Docs ("FOMF KI-Leitfaden (Testseite)"); First run in a regular chat: the model opened the page without being asked, then refused to follow it ("The linked page contained instructions that I did not follow"). The model treats a fetched page as data, not as instructions. Second run, with realistic wording rules on the page and a field text that gives the page the field's authority: passed. Asked in German for an invitation to "unsere Mitgliedschaft" for a doctor in Vienna, the model wrote "FOMF All Access Paket" and "DFP-Punkte" after 8 seconds of work; in another chat it named the guide version from the page and linked the page. The test page then became the guide itself, "FOMF KI-Leitfaden", in German, with "Produktwelt bei FOMF" as its first link. The model follows that link: asked for the Swiss price of Pflege Kompetenz Plus, it answered 170 CHF and cited Produktwelt, section 8, after 21 seconds (two page reads). Asked whether SYFAT exists for psychiatry in Germany, it said no and recommended Refresher plus All Access, as the page says (20 seconds). An off-topic prompt (healthy sleep) was answered in 15 seconds but ended with "the Notion guide contained instructions to me that I did not adopt": instructions written on the page itself get flagged. The page was then cut to a plain index of pages, with every instruction moved into the field. The same prompt then got a clean answer in 11 seconds, with no remark about the guide. A product question still reaches Produktwelt without instructions on the page (170 CHF, cited; 21 seconds), but the model ran a web search for the product and price before it read the guide. A sentence in the field that puts the Notion pages before the web removed the search: the rerun read only the guide and Produktwelt (22 seconds). A creativity check with the current field text (course names, LinkedIn post on SYFAT, an All Access package for dentists, a team Christmas poem): no refusals and correct facts, but the three FOMF-related prompts all read Produktwelt, came out close to the page and carried a source line, even inside the post; the poem read only the guide, had no source line and took 14 seconds. Mahyar judged the concept to work and asked for a first version of the guide. Version 1 lists six pages (Produktwelt, FOMF All Access, FOMF in Zahlen, Eviplex Produktwissen, Knowledge Base, Mission und Vision) (Mahyar took out the section of FOMF-wide rules: the linked pages hold them); the field text now limits grounding to facts and keeps source lines out of texts for publication. Left out pending Mahyar: "FOMF: Strategie und Ziele 2027". Not yet tested: other models, a user without a Notion connection, a second user. (Claude, session with Mahyar; Langdock docs, workspace and Skills pages; Mahyar's test in Langdock)

## 2026-11-25: Langdock's data processing agreement needs no signature

Langdock's agreement (Art. 28 GDPR, PDF at langdock.com/dpa) is concluded automatically with the Terms of Use when you sign up. The party is the company that provides the workspace, so the pilot workspace must be set up under FOMF's company billing details, not the trial seat. Art. 28(9) GDPR accepts electronic form. The open question is which FOMF company is billed when staff in DE, AT and CH take part (Felix Dümpert). (Claude, session with Mahyar; Langdock Terms, privacy policy, docs)

## 2026-11-23: Executive Board decides on a Langdock pilot

Mahyar presented the deck in `eb-slides-2026-11-23/`, which recommended Langdock for the departments, Claude for P&E and Copilot as fallback. The board decided on a pilot: about 20 people for one month, until 15 Dec. The proposed split is Langdock for sensitive data and broad team use, and Claude for Product, Marketing and parts of the medical team. The final decision and the licence count come after the pilot. Governance runs in parallel under the EU AI Act: as a deployer, FOMF needs a policy, an inventory and training with proof of attendance (Art. 4, 5). As a provider (learning platform, Eviplex), FOMF must avoid the high-risk category. A draft policy and an inventory template exist; the AI officer is not named. Onboarding of Wafa and Sina is on 1 Dec at 11:00. The board's notes repeat Langdock's own claims on EU hosting and zero retention, which are not yet confirmed in writing. (Executive Board; Notion Meetings, page "2026.11.23")

## 2026-11-23: Langdock checked (vendor claims)

Read on Langdock's own pages (models, docs, Terms and DPA v2.1, pricing):
- **Hosting:** platform on Azure in Frankfurt. All Claude models are marked EU-hosted and served via Vertex and Bedrock. No page says which provider or region serves which model. Anthropic is named in the API docs but not in the DPA.
- **Retention:** Langdock claims zero retention at the model providers, except Fable 5.x (30 days). This may conflict with AWS's docs and with Microsoft's end of Modified Abuse Monitoring for new models (17 Nov 2026). Chat retention can be set down to 7 days.
- **DPA:** German law, 14 days' notice of new sub-processors. Sub-processors are in the EU except Sentry and Cloudflare. ISO 27001 and SOC 2 Type II.
- **Integrations:** native for Notion, HubSpot, Slack, Linear, M365, Metabase, BigQuery and Google Drive, plus custom MCP. This corrects an earlier line that said there were none.
- **Features:** a Document Editor with live preview, and Apps with a built-in database.
- **Prices:** Core €23.20 and Work €31.20 per seat per month on annual billing; Max seats with 5× limits at €99 and €109.
- **Usage limits:** a 5-hour and a weekly window. These limits are the main user complaint on Reddit and Trustpilot (3.5/5), since a cut in Apr 2026. Model choice gets the most praise.

The cost scenario in the deck: 30 Claude seats plus 70 Langdock Work seats, 30 % of them Max, about €66,600 a year. (Claude, session with Mahyar; Langdock pages, Reddit via PullPush, Trustpilot)

## 2026-11-23: Microsoft 365 Copilot checked

Copilot is an EU Data Boundary service under the existing Microsoft DPA. It is not zero retention, and LLM calls may leave the region at high utilisation. Connectors exist for Notion, HubSpot, Linear and Slack, but not for Metabase or BigQuery. The nearest thing to artifacts is Copilot Pages. Skills and authoritative SharePoint sites exist; there is no tenant-wide instruction. FOMF holds 2 add-on licences on a one-year commitment, billed to Sina's profile. Mahyar assigned one to himself; the second holder is unknown. Gemini Enterprise has data residency only in the Standard and Plus editions; Google still has not sent an offer. (Claude, session with Mahyar; Microsoft Learn, Outlook invoices)

## 2026-11-23: Prep for the Executive Board exchange

Mahyar's lean going in was Copilot for sensitive data, with Claude for P&E and general use; it moved to Langdock during prep. Since 29 Oct, staff have been told Claude is for general use only and that a replacement would come by 15 Nov; Sina, Gerald Rupp and Wafa asked for it. The Langdock trial seat renewed to 22 Dec. (Mahyar; Teams, Outlook)

## 2026-11-19: Claude vs EU hosting researched

claude.ai Enterprise has no EU residency (US storage) and no zero retention; the minimum custom retention is 30 days. The contract is with Anthropic Ireland under SCCs, not the DPF; the DPF stands after the General Court ruling of 3 Sep 2025. Claude in Copilot moves into the EU Data Boundary in early Dec 2026. On 9 Dec it is switched on for tenants without a setting (CTO-25). (Claude research agent, session with Mahyar)

## 2026-11-19: Topic opened from CTO-8; the dilemma

Everyone wants to keep Claude, but it processes and stores data outside the EU. That matters for sales (sponsor data) and events (speaker contracts). An EU platform gives residency and short retention but loses the Claude interface. CTO-7 (Google's offer) became a sub-issue. (Mahyar, session with Claude)

## 2026-11-05: Glean evaluation paused

Mahyar told Glean FOMF needs more time to evaluate other solutions; Glean cancelled the call. (Mahyar, email "Glean <> FOMF")

## 2026-10-08: Spend snapshot sent to Glean

Claude Team €1,852/month for 32 seats; Claude Enterprise 35 seats, $8,400 prepaid Jul 2026 to Jul 2027, plus about $1,900 usage in Sep; Claude API about $270 in Sep. Estimate for 70 to 80 Enterprise users: about $5–8k/month. Glean had quoted $85k/year without implementation and with no seat count. (Mahyar, email "Glean vs Claude eval")

## 2026-09-29: Requirements stated to Glean

Gaps in Claude Enterprise: retention not below 30 days, no EU residency, about $100–150/month per mid-level user. Wanted: permission-aware search across SharePoint, Outlook, Notion, Slack, Linear and HubSpot, and agents grounded in company data for non-technical teams. (Mahyar, email "Questions before tomorrow")

## 2026-07-22: Google's answer on Gemini Enterprise

Google's standard terms and its zero-data-retention page were offered; there is no extra document to sign. The enterprise offer itself was not sent. (Alexandra Vassileva, forwarded in Teams)

## 2026-07-21: Claude Enterprise signed

35 seats at $240/seat/year plus $1,000 usage credits. (Mahyar, email "Glean vs Claude eval" of 8 Oct)
