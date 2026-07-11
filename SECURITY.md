# CricPro — Security Policy

## 1. Scope
This document defines security requirements and practices for CricPro across the mobile client (Flutter), backend (Supabase/Postgres), and third-party integrations (Firebase, AdMob).

## 2. Authentication & Access Control

- All user authentication is handled via **Supabase Auth** (email/password or phone OTP). No custom auth system is built in-house.
- Passwords are never stored or handled directly by the app — Supabase Auth manages hashing and storage.
- Session tokens (JWTs) are stored securely on-device using Flutter's secure storage (`flutter_secure_storage`), never in plain shared preferences.
- **Role-based access control (RBAC)** is enforced at two layers:
  - **App layer:** UI hides/disables actions the current role (admin, scorer, player, viewer) shouldn't access.
  - **Database layer:** Supabase **Row Level Security (RLS)** policies enforce the same rules server-side, so the app-layer check is never the only line of defense. Every table (`teams`, `players`, `matches`, `balls`, `points_table`, `sponsors`, `ads_config`) must have explicit RLS policies before launch — default-deny, then allow by role.

## 3. Data Protection

- **In transit:** All traffic to Supabase and Firebase uses TLS/HTTPS by default (enforced by both platforms) — no custom endpoints that bypass this.
- **At rest (server):** Supabase/Postgres handles encryption at rest on their infrastructure.
- **At rest (device, offline mode):** Locally cached match/ball data (Hive or sqflite) should be treated as sensitive only in the sense of integrity, not confidentiality — but device-level OS encryption (standard on modern Android/iOS) is the baseline protection. No plaintext credentials are ever cached locally.
- **Secrets management:** `SUPABASE_URL`, `SUPABASE_ANON_KEY`, Firebase config, and AdMob IDs are injected via `--dart-define` build-time variables or a gitignored config file — never hardcoded into committed source, never logged.
- The Supabase **anon key** is safe to ship in the client by design (RLS is what actually protects data) — the **service role key** must never appear in the mobile app under any circumstance; it is server-side/admin-only.

## 4. Third-Party Integrations

- **AdMob:** Use only official `google_mobile_ads` SDK integration; no third-party ad mediation SDKs added without a security review of their data collection practices.
- **Firebase (FCM):** `google-services.json` / `GoogleService-Info.plist` are project-specific config, not secrets, but should still not be committed to a public repo.
- **Supabase Realtime:** Realtime channels should be scoped per-match/per-tournament, not globally broadcasting all data to all connected clients.

## 5. Offline Sync Security

- Client-generated UUIDs (via the `uuid` package) are used for offline-created records to avoid ID collisions on sync — these are not security-sensitive but must be validated server-side (RLS + constraints) so a malicious/modified client can't spoof ownership of another user's records.
- Sync operations must re-validate the authenticated user's permissions server-side on every write, even for data queued while offline — offline queueing must never be treated as a bypass of RLS.

## 6. Dependency & Supply Chain Security

- Run `flutter pub outdated` and review for security advisories before each release.
- Pin dependency versions in `pubspec.lock` for release builds; avoid `any` version constraints on security-sensitive packages (auth, storage, networking).
- Review permissions requested by any new plugin before adding it (especially camera/storage access for `image_picker`).

## 7. Data the App Collects

| Data | Purpose | Notes |
|---|---|---|
| Name, email/phone | Auth + identity | Required for login |
| Player photos, team logos | Display | Stored via Supabase Storage |
| Match/ball data | Core app function | Not personally sensitive beyond player names |
| Device/analytics events | Product analytics | See `ANALYTICS_PLAN.md` — anonymized where possible |
| Ad interaction data | Monetization | Governed by AdMob's own data policies, disclosed in-app |

A **privacy policy URL** is required for Play Store submission and must accurately reflect this table — required before Phase 2 launch (ads go live in Phase 2).

## 8. Incident Response

- Any suspected data exposure (e.g. an RLS misconfiguration found in testing or production) is treated as **P0** — pause the affected feature/table access if possible, patch, then audit for scope of exposure.
- Maintain a simple internal log of security-relevant changes (new RLS policy, new role, new third-party SDK) for traceability.

## 9. Responsible Disclosure

If a security issue is found (internally or reported by a user/tester), it should be:
1. Logged privately (not in a public issue tracker) until patched.
2. Assessed for user impact (which tables/roles affected).
3. Patched and verified via the RLS/auth test cases in `TEST_PLAN.md`.
4. Disclosed to affected users only if data was actually exposed, per standard practice.

## 10. Pre-Launch Security Checklist

- [ ] RLS enabled and tested on every table
- [ ] No service role key present anywhere in client code or repo history
- [ ] Secure storage used for auth tokens
- [ ] Privacy policy published and linked in Play Store listing and in-app
- [ ] Dependency audit run and clean
- [ ] Offline sync tested against spoofed/mismatched user IDs to confirm server-side rejection
