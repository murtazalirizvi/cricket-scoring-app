# CricPro — Support Plan

## 1. Purpose

Defines how user-facing issues get reported, triaged, and resolved after launch — covering everything from "I can't log in" to "my tournament's points table looks wrong."

## 2. Support Channels

| Channel | Use Case | Priority |
|---|---|---|
| In-app feedback/report form | Bug reports, scoring discrepancies, general feedback | Primary channel |
| Support email (e.g. support@cricproapp.com) | Account issues, sponsor/business inquiries | Secondary |
| Play Store reviews | Public feedback monitoring | Monitor, respond, don't rely on for resolution |
| FAQ / Help Center (in-app or linked web page) | Self-serve answers to common questions | First line of defense before a ticket is filed |

An **in-app feedback form is required for MVP** — even a simple "Report an Issue" button that captures device info + a screenshot + a text field is enough to start; it should log to a shared inbox or lightweight ticketing tool.

## 3. Support Tiers & SLA

| Tier | Definition | Example | Target Response |
|---|---|---|---|
| Critical | Data loss, can't score a live match, app crash on launch | Offline sync loses a completed match | Within 24 hours |
| High | Feature broken, no workaround | Undo button not working | Within 3 days |
| Medium | Feature broken, workaround exists | MOTM calculated wrong but can be manually overridden | Within 1 week |
| Low | Cosmetic, feature request | UI polish, "can you add X" | Backlogged, batched into roadmap review |

## 4. Common Issue Categories (Anticipated)

- **Sync issues** — offline match data not appearing after reconnecting (tie into `sync_failed` analytics event from `ANALYTICS_PLAN.md` to proactively catch these before users report them)
- **Scoring discrepancies** — a stat looks wrong (SR/CRR/RRR/NRR) — needs a fast internal path to check against the `balls` table directly
- **Login/auth issues** — OTP not received, password reset
- **Tournament setup confusion** — fixture generation or points table not behaving as expected
- **Ad/sponsor display issues** — ads not loading, sponsor logos missing or wrong

## 5. Escalation Path

1. **Tier 1 (Triage):** Support inbox owner categorizes severity using the SLA table above, checks the FAQ/known-issues list for a fast answer.
2. **Tier 2 (Investigation):** If it's a suspected bug, reproduce using the relevant `TEST_PLAN.md` scenario, or write a new test case if it's a gap.
3. **Tier 3 (Dev fix):** Bug logged with severity per `TEST_PLAN.md`'s bug triage table, goes into the appropriate sprint based on severity.
4. **Security-related reports** are routed immediately per `SECURITY.md`'s incident response process, bypassing normal ticket queueing.

## 6. Self-Serve Help Content (Build Alongside MVP)

Minimum FAQ topics to have ready at launch:
- How do I score a match offline?
- Why does my points table look different from what I expected? (explains NRR logic in plain language)
- How is Man of the Match calculated?
- How do I undo a scoring mistake?
- How do I add a sponsor to my tournament?
- How do I reset my password / recover my account?

## 7. Feedback Loop Into Product

- In-app feedback and support tickets should be tagged by feature area (scoring, tournaments, profiles, ads) and reviewed monthly alongside the `ANALYTICS_PLAN.md` KPIs — recurring support themes are a strong signal for the next phase's priorities, not just bugs to close out
- Any support issue that turns out to be a genuine data-integrity bug (wrong scorecard, wrong points table) automatically gets a corresponding regression test added, per the `TEST_PLAN.md` process

## 8. Team & Ownership (Early Stage)

At MVP/Phase 2 scale, support does not require a dedicated team — it can be owned by the founder/developer directly via the in-app form and support email, with a fixed weekly time block for triage. Revisit this once matches-scored-per-week and ticket volume justify a dedicated support role (a good trigger point to track via the KPIs in `ANALYTICS_PLAN.md`).

## 9. Support Readiness Checklist (Pre-Launch)

- [ ] In-app feedback form live and routing to a monitored inbox
- [ ] FAQ content published (in-app or linked page) covering the topics above
- [ ] Support email set up and monitored
- [ ] Severity/SLA table agreed and understood by whoever triages
- [ ] Known-issues list started (even if empty at launch) for fast Tier 1 responses
