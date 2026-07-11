# CricPro — Project Documentation

This folder contains the complete planning and reference documentation for building **CricPro**, a Flutter-based cricket scoring and tournament management app. Open this whole folder in your IDE (Cursor/VS Code) as your project reference root.

## Read in this order

1. **`EXECUTIVE_SUMMARY.md`** — What this product is, who it's for, and why it exists. Start here.
2. **`PRD.md`** — Full product requirements: features, tech stack, data model, phased scope, success criteria.
3. **`DEVELOPMENT_SETUP.md`** — How to set up your dev environment (no Android Studio required), connect a physical device, and deploy to the Play Store.
4. **`EXECUTION_PLAN.md`** — The step-by-step build plan, phase by phase, with concrete deliverables and exit criteria for each step.
5. **`SECURITY.md`** — Auth, data protection, RLS, secrets handling, and incident response.
6. **`TEST_PLAN.md`** — Testing strategy, test cases per feature, device matrix, and bug triage process.
7. **`ANALYTICS_PLAN.md`** — What gets tracked, key funnels, KPIs, and privacy handling.
8. **`SUPPORT_PLAN.md`** — Support channels, SLAs, escalation path, and self-serve help content.

## How these fit together

- `PRD.md` is the source of truth for *what* to build.
- `EXECUTION_PLAN.md` is the source of truth for *in what order* to build it.
- `DEVELOPMENT_SETUP.md` is *how* to get your machine ready to build it.
- `SECURITY.md`, `TEST_PLAN.md`, `ANALYTICS_PLAN.md`, and `SUPPORT_PLAN.md` are cross-cutting concerns that apply across every phase in `EXECUTION_PLAN.md` — each phase's exit criteria in `EXECUTION_PLAN.md` references back to these.

## Current Status

Pre-development — this documentation set is the complete planning reference before writing the first line of application code.
