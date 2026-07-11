# CricPro — Execution Plan (Step-by-Step, Phase by Phase)

This is the build-order reference. Each phase maps to the scope defined in `PRD.md` Section 5. Every step lists its concrete deliverable and exit criteria, so progress is checkable, not vague.

---

## Phase 0 — Environment & Foundation (Pre-Development)

| Step | Task | Deliverable | Exit Criteria |
|---|---|---|---|
| 0.1 | Complete environment setup | Working `flutter doctor` with no errors | Can run `flutter run` on a connected physical device |
| 0.2 | Create Supabase project | Live project with `SUPABASE_URL`/`SUPABASE_ANON_KEY` | Can connect from a test Flutter call |
| 0.3 | Create Firebase project | `google-services.json` in place | FCM test notification received on device |
| 0.4 | Create AdMob account | Test ad unit IDs available | Not integrated yet, just provisioned |
| 0.5 | Set up Git repo + branching strategy | Repo with `main`/`dev` branches | First commit pushed |
| 0.6 | Scaffold Flutter project (feature-first structure) | Empty but structured `lib/features/...` folders | Project builds and runs a blank home screen |
| 0.7 | Create Supabase schema (all tables from `PRD.md` §4) | Tables created with RLS stubs | Can insert/query a test row per table |

**Phase 0 exit criteria:** Empty app runs on a physical device, connects to Supabase, and every core table exists with at least placeholder RLS.

---

## Phase 1 — MVP: Core Scoring

**Goal (per PRD §5):** A scorer can run a full match ball-by-ball, offline, and produce a scorecard.

| Step | Task | Deliverable |
|---|---|---|
| 1.1 | Auth screens (login/signup) wired to Supabase Auth | Working credential login |
| 1.2 | Team CRUD (create/edit team, logo upload) | Team list + team detail screens functional |
| 1.3 | Player CRUD + multi-team assignment | Player list + player form functional |
| 1.4 | Match setup flow: toss, playing XI, format | Can create a match ready to be scored |
| 1.5 | `balls` table + local offline store (Hive/sqflite) wiring | Local writes succeed with no network |
| 1.6 | Ball-by-ball scoring UI (run buttons, extras, wicket modal) | Can score a full innings manually |
| 1.7 | Derived stats engine: SR, CRR, RRR, partnership tracker | Values update live and correctly after each ball |
| 1.8 | Undo last ball | Reverts state exactly, verified against `TEST_PLAN.md` cases |
| 1.9 | Fall of wickets timeline | Displays correctly during and after innings |
| 1.10 | Offline → online sync engine | Queued balls sync with no duplication (UUID-based) |
| 1.11 | Full scorecard screen + auto-generated match summary | Accurate scorecard rendered post-match |
| 1.12 | Player dashboard (basic): career runs, matches, average, SR | Reflects real match data correctly |
| 1.13 | Run Phase 1 test suite (unit + integration, per `TEST_PLAN.md`) | All MVP acceptance criteria pass |
| 1.14 | Internal dogfood match — score one real match live | Confirmed usable in real conditions |

**Phase 1 exit criteria:** MVP acceptance checklist in `TEST_PLAN.md` §9 fully passes. No P0/P1 bugs open.

---

## Phase 2 — Tournaments, Player Profiles & Monetization

**Goal (per PRD §5):** Full tournament engine live, rich player profiles, ads generating impressions.

| Step | Task | Deliverable |
|---|---|---|
| 2.1 | Tournament creation flow | Can create a tournament and add teams |
| 2.2 | Round-robin fixture generator (circle method) | Fixtures generated correctly, verified against `TEST_PLAN.md` cases |
| 2.3 | Points table engine + NRR calculation | Auto-updates correctly after each match result |
| 2.4 | Standings tiebreak sort (points → NRR → head-to-head) | Verified against known reference standings |
| 2.5 | Knockout bracket generator (single elimination) | Bracket screen functional for a basic knockout |
| 2.6 | Group stage + knockout hybrid support | Supports at least one real hybrid tournament format |
| 2.7 | MOTM auto-calculation + manual override | Correct MOTM suggested, override persists |
| 2.8 | Full player profile: best performances, form graph, format-split stats | `fl_chart` form graph renders correctly |
| 2.9 | Performance-based rating, recalculated post-match | Rating updates visibly after each match |
| 2.10 | AdMob integration (banner + interstitial) | Live ads render using real (non-test) ad units |
| 2.11 | Shareable scorecard image export | Generates a shareable image via `share_plus` |
| 2.12 | Full RBAC (admin/scorer/player/viewer) at app + RLS layer | Verified against `SECURITY.md` checklist |
| 2.13 | Multi-tournament support per organization | Can run 2+ tournaments concurrently without data bleed |
| 2.14 | Publish privacy policy (required once ads are live) | Linked in-app and in Play Store listing |
| 2.15 | Instrument analytics events per `ANALYTICS_PLAN.md` for all new Phase 2 flows | Events verified firing via Firebase DebugView |
| 2.16 | Run Phase 2 regression + new test suite | All Phase 2 features covered, no P0/P1 open |
| 2.17 | Internal test tournament — run a full multi-team round-robin live | Points table and NRR confirmed accurate end-to-end |

**Phase 2 exit criteria:** A full tournament can be run start-to-finish (fixtures → matches → points table → MOTM per match) with ads live and player profiles accurate.

---

## Phase 3 — Engagement, Advanced Formats & Sponsors

**Goal (per PRD §5):** Push notifications live, sponsor system operational, advanced tournament formats supported.

| Step | Task | Deliverable |
|---|---|---|
| 3.1 | FCM push notifications: match start, milestones, team's turn to bat | Notifications delivered reliably on test devices |
| 3.2 | Follow team/player feature | Users receive alerts only for followed entities |
| 3.3 | Social share cards for match results | Shareable image includes result summary, not just scorecard |
| 3.4 | Double elimination bracket support | Verified against a test double-elim tournament |
| 3.5 | Sponsor system: tournament title sponsor + team sponsor | Sponsor logos render correctly in designated slots (per Stitch UI spec) |
| 3.6 | Sponsor admin panel | Admin can upload/manage sponsor assets without dev involvement |
| 3.7 | Advanced stats visualizations / dashboard polish | Player/team dashboards visually complete per design spec |
| 3.8 | Support infrastructure live per `SUPPORT_PLAN.md` | In-app feedback form + FAQ published |
| 3.9 | Full regression pass across all three phases | No P0/P1 bugs; crash-free rate meets release gate |
| 3.10 | Prepare Play Store production listing (screenshots, description, data safety form) | Ready per `DEVELOPMENT_SETUP.md` §7 |
| 3.11 | Submit to Google Play (Internal/Closed testing track first) | App live to a limited test group |
| 3.12 | Promote to Production track after test-track validation | Public launch |

**Phase 3 exit criteria:** App is live on the Google Play Store, sponsors can be onboarded without developer involvement, and engagement features (notifications, follows, shares) are functioning.

---

## Cross-Phase, Ongoing Workstreams

These don't belong to a single phase — they run continuously starting in Phase 1:

- **Security:** RLS policy review before every phase ships (`SECURITY.md` checklist)
- **Testing:** Every new feature ships with its corresponding test cases before merging, not after (`TEST_PLAN.md`)
- **Analytics:** Every new user-facing flow gets its events defined at design time, not bolted on later (`ANALYTICS_PLAN.md`)
- **Support readiness:** FAQ content updated as new features ship, so self-serve help never lags behind the app (`SUPPORT_PLAN.md`)

## How to Use This Plan

Work top to bottom within a phase — later steps in a phase generally depend on earlier ones (e.g. scoring UI depends on the offline store existing first). Do not start Phase 2 tournament work before Phase 1's exit criteria are met — a tournament engine built on top of an unreliable scoring engine just compounds bugs. Each phase's exit criteria is the actual gate, not the calendar.
