# CricPro — Executive Summary

## The Problem
Local cricket clubs, weekend leagues, and grassroots tournaments still run almost entirely on paper scorebooks, WhatsApp groups, and manual Excel points tables. This means: no live scores for players' families, no historical stats for players, error-prone points tables, and zero monetization path for organizers who invest real time running these events.

## The Product
**CricPro** is a mobile-first Flutter app that digitizes the entire lifecycle of grassroots cricket: team/player management, live ball-by-ball scoring (works offline), automated tournament fixtures and points tables, individual player career tracking, and a built-in monetization layer (ads + sponsors) that lets organizers actually profit from running tournaments.

## Who It's For
- **Club admins / tournament organizers** — set up and run entire tournaments without spreadsheets
- **Scorers** — score matches ball-by-ball from a phone, even without signal at the ground
- **Players** — get a real career record: runs, averages, strike rate, form trends, MOTM awards
- **Fans/families** — follow live scores and get notified of milestones

## Why Now
Smartphone penetration among grassroots cricket communities is high, but no dominant free/lightweight tool owns this specific niche end-to-end (team management + live scoring + tournament admin + player careers + monetization, in one app). Existing tools tend to do one of these well, not all of them.

## Business Model
- **Ads:** AdMob banner/interstitial placements on non-critical screens (home, points table, tournament list)
- **Sponsors:** Direct-sold sponsor placements (tournament title sponsor, team sponsor logos) — a separate revenue stream from ads, sold to local businesses supporting the tournament
- Future: potential freemium tier (unlimited tournaments/teams for paid clubs)

## Technical Approach
Built entirely in **Flutter** for a single Android + iOS codebase, backed by **Supabase** (Postgres + Auth + Realtime), with **offline-first scoring** as a core architectural requirement — not an afterthought — since matches are often played with no signal.

## Roadmap at a Glance
| Phase | Focus | Outcome |
|---|---|---|
| MVP | Core scoring | A scorer can run a full match offline and produce a scorecard |
| Phase 2 | Tournaments + monetization | Full tournament engine, player profiles, ads live |
| Phase 3 | Engagement + sponsors | Push notifications, sponsor system, advanced formats |

## Success Looks Like
- Matches scored end-to-end with zero data loss, online or offline
- Accurate, real-time points tables and NRR across a full tournament
- Player profiles that organizers and players trust as their official record
- A working, if modest, ad + sponsor revenue stream by end of Phase 3

## What This Document Set Covers
This project's `/CricPro` folder contains the full reference set for building CricPro from spec to launch:
- `PRD.md` — full product requirements
- `DEVELOPMENT_SETUP.md` — environment, IDE, and deployment setup
- `SECURITY.md` — security and data-handling requirements
- `TEST_PLAN.md` — testing strategy across all features
- `ANALYTICS_PLAN.md` — what we track and why
- `SUPPORT_PLAN.md` — how user issues get handled post-launch
- `EXECUTION_PLAN.md` — step-by-step build plan, phase by phase
