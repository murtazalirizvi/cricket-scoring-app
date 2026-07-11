# CricPro — Analytics Plan

## 1. Purpose

Analytics exist to answer three questions on an ongoing basis:
1. Are people actually completing the core action (scoring a full match)?
2. Where do users drop off in key flows (onboarding, match setup, tournament creation)?
3. Is the monetization layer (ads/sponsors) performing, without hurting core usage?

## 2. Tooling

- **Firebase Analytics** — primary event tracking, integrates natively with the existing Firebase project (already required for FCM), no extra SDK needed
- **Firebase Crashlytics** — crash and non-fatal error tracking, essential for a scoring app where a crash mid-match is a serious problem
- Optional Phase 3 addition: a dedicated product analytics tool (e.g. Mixpanel/Amplitude) if funnel/retention analysis needs outgrow Firebase's dashboards

## 3. Key Events to Track

### Onboarding & Auth
- `sign_up_started`, `sign_up_completed`, `login_success`, `login_failed`

### Team & Player Management
- `team_created`, `player_created`, `player_added_to_team`

### Match Lifecycle
- `match_setup_started`, `toss_completed`, `playing_xi_selected`, `match_started`
- `ball_scored` (with metadata: runs, extra type, wicket bool — but **not** any personally identifying info beyond internal player ID)
- `ball_undone`
- `innings_completed`, `match_completed`
- `match_abandoned` (if a match is started but never finished — key drop-off signal)

### Tournament Engine
- `tournament_created`, `fixtures_generated`, `points_table_viewed`, `bracket_viewed`

### Player Profile
- `dashboard_viewed`, `form_graph_viewed`, `player_profile_viewed` (viewing someone else's)

### Monetization
- `ad_impression`, `ad_click`, `interstitial_shown`, `sponsor_logo_viewed`, `sponsor_logo_clicked`

### Offline/Sync
- `offline_scoring_started`, `sync_success`, `sync_conflict_detected`, `sync_failed` — critical for monitoring the reliability of the offline-first architecture in the real world, not just in testing

## 4. Key Funnels

1. **Onboarding funnel:** sign_up_started → sign_up_completed → team_created → player_created → match_started
2. **Match completion funnel:** match_started → toss_completed → playing_xi_selected → ball_scored (first) → innings_completed → match_completed — drop-off here is the single most important funnel in the whole app, since match completion is the core value delivered
3. **Tournament adoption funnel:** tournament_created → fixtures_generated → first match in tournament completed → points_table_viewed

## 5. Core KPIs / Dashboards

| KPI | Why it matters |
|---|---|
| Matches completed / week | Core usage health metric |
| Match abandonment rate | Signals scoring UX friction or bugs |
| Sync failure rate | Signals offline-architecture reliability issues |
| DAU / MAU | Standard engagement ratio |
| Retention (D1/D7/D30) | Whether clubs come back for their next match/tournament |
| Ad impressions & CTR | Monetization health |
| Sponsor logo views/clicks | Justifies sponsor pricing to future sponsors |
| Avg. session length during live scoring | Sanity check against expected match duration |

## 6. Privacy & Data Minimization

- No event should carry a player's full name, phone number, or email — use internal IDs only; join to identity only in secured backend systems, never in the analytics event payload itself
- Users should be able to opt out of non-essential analytics (crash reporting can remain mandatory for stability, usage analytics should be toggleable per app store guidelines and, where applicable, local privacy law)
- Analytics collection must be disclosed in the privacy policy referenced in `SECURITY.md`

## 7. Reporting Cadence

- **Weekly:** core usage KPIs (matches completed, abandonment rate, sync failure rate) reviewed during active development and immediately post-launch
- **Monthly:** retention, monetization performance, funnel drop-off trends, reviewed against roadmap priorities
- **Per-release:** crash-free session rate compared before/after each release, as a release health gate

## 8. Instrumentation Checklist (Before Each Phase Ships)

- [ ] All new screens/flows have corresponding events defined before development starts, not after
- [ ] Events tested to confirm they actually fire (via Firebase DebugView) before release
- [ ] No PII present in any event payload
- [ ] Dashboards updated to reflect any new funnel steps introduced that phase
