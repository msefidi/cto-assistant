---
name: linear-one-issue-rule
description: "One Linear issue per piece of work, never a copy on the CTO board; team-visible work stays in the team; briefs link folders to team issues and projects"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 45ffa433-a5d2-45c6-8a27-60f144e0981a
  modified: 2026-12-08T22:52:13.086Z
---

Every piece of work has exactly one Linear issue. If Mahyar does it himself (decide, ask, write, check), it goes on his private board `CTO`. If a product team builds it or needs to see it, it stays in that team's Linear (assigned to Mahyar if he does it) and is never duplicated on `CTO`; never add another team to a `CTO` project either, that makes it visible. A topic's brief names its related team issues in its source map; Linear itself carries no cross-links from `CTO`. A long-running topic is a `CTO` project (issues in it only when Mahyar asks, [[issues-only-on-request]]); a short bounded topic is one issue with the label *Folder* ([[topics-as-linear-projects]]). Mahyar's Board ([[artifact-index]] row `my-board`) shows his open `CTO` projects and issues.

**Why:** decided 20 Nov 2026. A duplicate drifts (CTO-1 vs EVP-1314/1315 sat out of sync for three weeks), a link from the private board shows up on the team's issue, and removing team issues would cost the team visibility. The board is the backend for the topics Mahyar follows, not an inbox of everything.

**How to apply:** before filing Mahyar's work, ask "does a team need to see this?" Yes → team issue; no → `CTO`. When a topic gains or loses a related team issue, update its source map. Keep the Eviplex Watchlist out of his board; the Friday weekly reviews it.
