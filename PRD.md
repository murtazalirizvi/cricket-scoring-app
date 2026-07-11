# Product Requirements Document — CricPro
*(replace with your chosen APP NAME)*

**Format:** Single-file PRD (Markdown). This document is the complete build reference for the app. Everything — feature specs, data model notes, phasing — lives inline in this one file.
**Target Platform:** Mobile (Android + iOS)
**Framework:** Flutter (Dart)

---

## 1. Overview

CricPro is a mobile-first cricket scoring and tournament management app built in Flutter for local cricket clubs, tournament organizers, scorers, and players.

The app lets users:

- Manage teams and player rosters.
- Score matches ball-by-ball in real time, even while offline.
- Run full tournaments (round-robin, knockout, and hybrid formats) with auto-updating points tables and Net Run Rate.
- Track individual player careers — runs, wickets, averages, strike rates, form trends, and a performance-based rating.
- Monetize through AdMob ads and a separate sponsor system for tournaments and teams.
- Keep followers engaged via push notifications and shareable social/scorecard cards.

**Primary users:**

- **Tournament Organizers / Club Admins** — set up tournaments, teams, fixtures, sponsors.
- **Scorers** — run live ball-by-ball scoring during matches.
- **Players** — view personal dashboards, career stats, and follow teams.
- **Viewers / Fans** — follow live scores and receive alerts.

**Core value proposition:** A single, offline-capable tool that replaces paper scorebooks and spreadsheets, giving amateur and semi-pro cricket communities professional-grade scoring, statistics, and tournament administration.

---

## 2. Prerequisites / Tech Stack

### Tech Stack

| Layer | Choice |
|---|---|
| Frontend | Flutter (Dart) |
| State Management | Bloc (flutter_bloc) |
| Backend / DB | Supabase (Postgres, Supabase Auth, Supabase Realtime) |
| Offline Local Storage | Hive or sqflite, syncing back to Supabase on reconnect |
| Charts | fl_chart |
| Ads | google_mobile_ads (AdMob) |
| Push Notifications | Firebase Cloud Messaging (FCM) |
| IDE | Cursor |
| Version Control | Git / GitHub |

### Suggested Flutter Packages

- `flutter_bloc`, `bloc` — state management
- `supabase_flutter` — auth, DB, realtime
- `hive`, `hive_flutter` or `sqflite` + `path_provider` — offline store
- `fl_chart` — form graphs / stats charts
- `google_mobile_ads` — banner + interstitial ads
- `firebase_core`, `firebase_messaging` — push notifications
- `connectivity_plus` — detect online/offline for sync
- `image_picker` — team logos / player photos
- `share_plus` + a widget-to-image approach (e.g. screenshot / RepaintBoundary) — shareable scorecard/social images
- `uuid` — client-side ID generation for offline records
- `intl` — date/number formatting

### Required Accounts & Environment Setup (before development starts)

- **Flutter SDK** — stable channel, Flutter 3.22+ / Dart 3.4+ (or latest stable). Verify with `flutter doctor`.
- **Supabase project** — create project; obtain `SUPABASE_URL` and `SUPABASE_ANON_KEY`. Configure Auth providers (email + phone/OTP). Enable Realtime on relevant tables (`matches`, `balls`, `match_state`, `points_table`).
- **Firebase project** — for FCM. Add Android app (`google-services.json`) and iOS app (`GoogleService-Info.plist`). Configure APNs key for iOS push.
- **AdMob account** — create app + ad units (one banner, one interstitial minimum). Obtain App ID and ad unit IDs. Use test ad unit IDs during development.
- **Android/iOS build setup** — Android Studio / Xcode toolchains, valid signing configs, minimum SDK levels set (Android `minSdkVersion` 23+, iOS 13+).
- **CLI tools** — `flutter`, `dart`, `git`. Optional: `supabase` CLI for migrations, `firebase` CLI.
- **Secrets handling** — keep keys in `--dart-define` env vars or a gitignored config; never commit keys.

---

## 3. Complete Feature List

### Team & Player Management

- Create/edit teams: name, logo (image upload), home ground, captain.
- Create/edit players: name, photo, role (batsman / bowler / all-rounder / wicketkeeper), batting style (RHB/LHB), bowling style (e.g., right-arm fast, left-arm orthodox).
- Players assignable to multiple teams (many-to-many via a join relationship).

### Authentication & Player Profiles

- Credential-based login: email or phone, with password or OTP.
- Personal dashboard: career runs, matches played, batting average, bowling average, strike rate.
- Best performances list: highest individual score, best bowling figures (e.g., 5/23).
- Form graph: last 5–10 matches performance trend (rendered with fl_chart).
- Performance-based player rating: recalculated after every match.
- Career stats split by format: T20 / ODI / custom.

### Pre-Match Setup

- Toss: record toss winner + decision (bat / bowl).
- Playing XI selection: pick from the full squad.
- Match format setup: overs count, format type (T20 / ODI / custom).

### Live Ball-by-Ball Scoring

- Manual per-ball entry: runs scored, extras (wide, no-ball, bye, leg-bye), wicket type, dismissed player, bowler, striker/non-striker.
- Undo last ball: full recalculation of all derived stats after undo.
- Live derived metrics: batsman strike rate, Current Run Rate (CRR), Required Run Rate (RRR — 2nd innings only).
- Partnership tracker: current partnership runs & balls; resets on each wicket.
- Fall of wickets timeline: score + over at each dismissal.

### Tournament Engine

- Fixture generator: random / round-robin using the circle method; handles odd team counts with a bye.
- Points table: auto-updated after each match — 2 pts win / 1 pt tie or no-result / 0 pts loss.
- Net Run Rate (NRR) calculation: uses full allotted overs when a team is all out.
- Standings tiebreak sort: points → NRR → head-to-head.
- Knockout bracket generator: single and double elimination.
- Group stage + knockout hybrid format support.

### Post-Match

- Man of the Match (MOTM): auto-calculated from a weighted performance formula (runs, boundary bonus, wickets, catches, strike-rate/economy modifiers), with manual admin override.
- Auto-generated match summary text.
- Full scorecard: batting card, bowling card, extras breakdown.
- Shareable scorecard image export.

### Monetization

- AdMob integration: banner + interstitial ads.
- Sponsor system (separate from ads): tournament title sponsor + team sponsor, managed via admin panel.

### Engagement

- Push notifications: match start, milestones (fifties/centuries/five-fors), team's turn to bat.
- Follow a team/player for match alerts.
- Social share cards for match results.

### Technical / Ops

- Offline-first scoring with sync-back when reconnected.
- Role-based access control: team admin, scorer, player, viewer.
- Multi-tournament support per organization/club.

---

## 4. Key Data Entities

*(One-line reference list — not a full schema.)*

- **teams** — team identity: name, logo, home ground, captain.
- **players** — player identity: name, photo, role, batting/bowling style.
- **team_players** — join table linking players to multiple teams.
- **tournaments** — tournament config: name, format, organizer, sponsor refs.
- **matches** — match records: teams, format, overs, toss, status, result.
- **balls** — per-delivery log: runs, extras, wicket info, striker/bowler.
- **match_state** — live snapshot: current score, wickets, overs, partnership, on-strike batter.
- **player_ratings** — per-player rating value, recalculated post-match.
- **points_table** — per-tournament standings: played, W/L/T, points, NRR.
- **users** — auth accounts + role + linked player profile.
- **sponsors** — sponsor entities and their tournament/team associations.
- **ads_config** — ad unit configuration and placement flags.

---

## 5. MVP Scope vs Phase 2 vs Phase 3

### MVP (Phase 1) — Core scoring & basic stats

*Goal: a scorer can run a full match ball-by-ball, offline, and produce a scorecard.*

- Team & Player Management (create/edit teams, players; multi-team assignment).
- Authentication (credential login — email/phone + password/OTP).
- Pre-Match Setup (toss, playing XI, match format).
- Live Ball-by-Ball Scoring (per-ball entry, undo, CRR/RRR/SR, partnership tracker, fall of wickets).
- Post-Match: full scorecard + auto-generated match summary.
- Offline-first scoring with sync-back to Supabase.
- Basic role-based access (scorer, viewer).
- Player dashboard essentials: career runs, matches played, averages, strike rate.

### Phase 2 — Tournaments, profiles & monetization

- Tournament Engine (round-robin fixture generator, points table, NRR, tiebreak sort).
- Knockout bracket generator (single elimination) + group-stage basics.
- MOTM auto-calculation with admin override.
- Full player profiles: best performances, form graph, format-split stats.
- Performance-based player rating recalculated after each match.
- AdMob integration (banner + interstitial).
- Shareable scorecard image export.
- Full role-based access control (team admin, scorer, player, viewer).
- Multi-tournament support per organization/club.

### Phase 3 — Engagement, advanced formats & sponsors

- Push notifications (match start, milestones, team's turn to bat) via FCM.
- Follow a team/player for alerts.
- Social share cards for match results.
- Double elimination + full group-stage → knockout hybrid support.
- Sponsor system (tournament title + team sponsors) with admin panel management.
- Advanced stats visualizations and dashboard polish.

---

## 6. Non-Functional Requirements

- **Offline support:** Scoring must function fully offline. All ball entries persist to local storage (Hive/sqflite) and reconcile to Supabase on reconnect without data loss or duplication (client-generated UUIDs + conflict handling).
- **Live-scoring performance:** Per-ball entry and derived-stat recalculation (SR, CRR, RRR, partnerships, fall of wickets) should feel instant — UI update target < 100 ms per ball. Undo must recompute derived state correctly and quickly.
- **Realtime latency:** For online viewers, live updates propagated via Supabase Realtime should appear within ~1–2 seconds of a ball being scored.
- **Scalability:** Support multiple simultaneous tournaments and concurrent live matches per organization without degraded scoring performance; data model must scale to large ball-by-ball volumes.
- **Security / access control:** Role-based permissions (team admin, scorer, player, viewer) enforced both in-app and at the database layer (Supabase Row Level Security). Secrets/keys never hardcoded or committed.
- **Data integrity:** Sync must be idempotent; derived aggregates (points table, NRR, ratings) must remain consistent after retries or conflict resolution.
- **Reliability:** No loss of in-progress match data on app kill, crash, or connectivity drop.

---

## 7. Success Criteria

- A scorer can complete a full match ball-by-ball entirely offline, and all data syncs correctly to Supabase on reconnect with no loss or duplicates.
- After a match ends, the app produces a correct full scorecard (batting card, bowling card, extras breakdown) and an accurate auto-generated match summary.
- All live derived stats (strike rate, CRR, RRR, partnership, fall of wickets) update accurately in real time, and undo correctly recalculates them.
- A player can log in and view a personal dashboard with accurate career runs, matches played, averages, and strike rate.
