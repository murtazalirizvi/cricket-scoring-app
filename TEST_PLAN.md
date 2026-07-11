# CricPro — Test Plan

## 1. Testing Strategy Overview

Testing is layered across four levels, matching Flutter's standard testing pyramid:

| Layer | Tool | Purpose |
|---|---|---|
| Unit tests | `flutter_test` + `mocktail` | Pure logic: fixture generator, NRR calculation, MOTM formula, SR/CRR/RRR math |
| Widget tests | `flutter_test` | Individual screens/components render and respond correctly in isolation |
| Integration tests | `integration_test` package | Full user flows end-to-end on a real or virtual device |
| Manual / UAT | Human testers | Real-device, real-match scoring sessions; usability; edge cases automation misses |

**Target coverage:** 80%+ on core logic (`balls` processing, fixture generation, points table, NRR, rating/MOTM calculation) — these are the modules where a silent bug produces a wrong scorecard or wrong standings, which is unacceptable for a scoring app. UI coverage can be lighter, prioritized by how frequently a screen is used.

## 2. Unit Test Cases (Core Logic)

### Ball-by-ball scoring engine
- Correct run accumulation across normal deliveries, boundaries, extras
- Wide/no-ball correctly adds run(s) without counting as a legal delivery
- Bye/leg-bye adds runs without crediting the batsman
- Wicket correctly ends the striker's innings and updates fall-of-wickets
- Over completion correctly rotates strike and increments bowler's over count
- **Undo** correctly reverts the exact last ball and recalculates all derived stats (SR, CRR, RRR, partnership) to their pre-ball state
- Innings-ending conditions (all out, overs completed, target chased) correctly detected

### Derived stats
- Strike rate = (runs/balls)×100, including edge case of 0 balls faced (should not divide by zero)
- Current run rate calculated correctly at any point in an innings
- Required run rate calculated correctly only in 2nd innings, correctly handles last-over edge cases
- Partnership resets to 0/0 immediately on a wicket falling

### Fixture generator
- Round-robin circle method produces exactly N×(N-1)/2 matches for N teams
- Odd number of teams correctly assigns a bye each round, no team plays twice in a round
- Every team plays every other team exactly once (single round-robin)

### Points table & NRR
- Win/loss/tie/no-result correctly assign 2/0/1/1 points
- NRR calculation uses **full allotted overs**, not actual overs faced, when a team is all out — this is the single most error-prone piece of logic and needs a dedicated set of test cases with known correct NRR values from real cricket scorecards
- Standings sort correctly applies points → NRR → head-to-head in that order

### MOTM formula
- Formula output deterministic and reproducible for a given match's stat line
- Manual override correctly persists and overrides the calculated MOTM without altering underlying stats

## 3. Widget Tests

- Live scoring input pad: all run buttons (0-6), extras, and wicket trigger correct state updates
- Undo button: confirmation dialog appears, and cancel vs confirm both behave correctly
- Points table screen: renders correctly with 0 teams, 1 team, and a full tournament's worth of teams
- Player dashboard: renders correctly with zero match history (new player) vs. an established career
- Form graph: renders correctly with fewer than 5 matches (edge case for a new player) and with 10+ matches

## 4. Integration Tests (End-to-End Flows)

1. **Full match flow:** create team → add players → create match → toss → playing XI → score full innings ball-by-ball → complete match → verify scorecard and MOTM are correct
2. **Offline scoring flow:** start scoring with network disabled → complete several overs offline → re-enable network → verify all balls sync to Supabase with no duplicates or data loss
3. **Tournament flow:** create tournament → add teams → generate fixtures → simulate results for each match → verify points table and NRR update correctly after each result
4. **Auth + profile flow:** sign up → log in → view empty dashboard → play a match → verify dashboard now reflects that match's stats
5. **Undo flow:** score several balls → undo → verify live stats (SR/CRR/RRR/partnership) match the pre-ball state exactly, not just approximately

## 5. Manual / UAT Testing

- Run at least one **real live match** scored entirely through the app during development (dogfooding) before Phase 1 sign-off
- Test on at least 2 different physical Android devices of different screen sizes/OS versions (per the device matrix below)
- Test the scoring screen specifically for one-handed usability and outdoor sunlight readability, per the design intent in the Stitch UI spec
- Test poor-connectivity scenarios at an actual ground location if possible, not just airplane mode in a office/home

## 6. Device / OS Test Matrix

| Device Tier | Example | Priority |
|---|---|---|
| Low-end Android | Budget device, Android 10-11 | High — likely common among target users |
| Mid-range Android | Android 12-13 | High |
| Recent Android | Android 14+ | Medium |
| iOS (Phase 2+ if iOS supported) | Recent iPhone | Medium |

## 7. Regression Testing

- Before every release (including Phase updates), re-run the full integration test suite plus a manual smoke test of: create team, score one over, view points table, view player profile
- Maintain a running regression checklist that grows as bugs are found and fixed — every fixed bug gets a corresponding permanent test case

## 8. Bug Triage Process

| Severity | Definition | Example | SLA to fix |
|---|---|---|---|
| P0 | Data loss or incorrect match/tournament results | Wrong NRR, lost offline data on sync | Before next release, blocks release |
| P1 | Feature broken but workaround exists | Undo doesn't work for wickets specifically | Within current sprint |
| P2 | UI/UX issue, non-blocking | Misaligned button on one screen size | Next sprint |
| P3 | Cosmetic / nice-to-have | Icon inconsistency | Backlog |

## 9. MVP Acceptance Criteria (Exit Criteria for Phase 1)

- [ ] A full match can be scored ball-by-ball, entirely offline, with zero data loss on sync
- [ ] Undo correctly recalculates all derived stats in 100% of tested scenarios
- [ ] Scorecard and match summary are accurate against a manually verified reference match
- [ ] Player dashboard shows accurate career stats after at least 3 test matches
- [ ] No P0 or P1 bugs open
