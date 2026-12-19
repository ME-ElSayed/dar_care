# Dar Care — Codex Repository Instructions

## Source of truth

- Read `docs/implementation-plan.md` for the approved architecture, roadmap, constraints, and unresolved decisions.
- Read relevant architecture documents and feature/API records before changing code.
- Treat the supplied Patient Figma and verified Postman/backend contracts as sources of truth. Do not invent designs, routes, endpoint paths, DTO fields, permissions, or business rules.
- The supplied Figma describes the Patient-facing app. Do not invent Caregiver-provider screens. Build only its app foundation until separate Caregiver designs and API requirements are provided.

## Working method

- Start significant work with a read-only repository/design/API preflight.
- Implement one approved phase or one complete feature vertical slice at a time.
- Before editing, summarize scope, files likely to change, assumptions, dependencies, and acceptance checks.
- Do not begin the next phase automatically after finishing the current one.
- Preserve existing uncommitted changes. Inspect `git status` first. Do not overwrite or delete unrelated work.
- Do not commit, push, deploy, rotate credentials, or perform destructive Git operations without explicit approval.

## Architecture

- Monorepo managed by Melos.
- Independent Patient and Caregiver Flutter apps.
- Start with a few shared packages: `app_core`, `design_system`, `networking`. Add more only when real reuse and boundaries justify them.
- Feature-first Clean Architecture (`data`, `domain`, `presentation`) inside each app.
- Cubit for straightforward state; Bloc for complex event-driven workflows.
- GoRouter per app; centralize auth/role guards. Use stateful nested navigation only where the confirmed flow needs preserved tab stacks.
- Dio for networking. Verify every API contract in Postman/backend before implementation.
- Drift for local relational data; separate encrypted account databases and secure key lifecycle only after validating the current supported encryption integration.

## Design rules

- Inspect Figma components, variables, assets and prototype interactions before implementing affected screens.
- Reuse exact Figma assets; do not substitute or redraw them without approval.
- Preserve Arabic RTL, light/dark themes, responsive mobile layouts and the design-system tokens.
- Figma handoff requirements are mandatory: 48x48 touch targets, >=8px neighboring spacing, safe areas, semantic labels/focus management, error announcements, contrast, system text scaling including 130%, and reduced motion.
- Figma frames represent both screens and states; do not create one route per state frame.
- Android phones are the initial target. Do not add tablet/desktop scope.

## Security and privacy

- `.env` assets contain public client configuration only, never secrets.
- Never log passwords, OTPs, tokens, API keys, private messages, prescription data or medical records.
- Do not disable TLS validation. Certificate pinning requires a documented rotation/recovery plan.
- Do not assume Firebase, FCM, realtime protocol, upload provider, token refresh, map provider or payment provider; verify first.
- Do not add biometrics, product analytics or session replay.
- Keep account data isolated. Follow approved data-retention and deletion rules; do not invent a retention duration.

## Quality gates

- Use official `dart format` defaults.
- Run relevant tests after each task.
- Before a feature is complete: zero `flutter analyze` errors/warnings, relevant tests passing, Figma comparison complete, and docs updated where needed.
- Before merge: full relevant test suite, local build, Codex self-review, and teammate review for major features/architecture.
- No GitHub Actions/CI pipeline unless explicitly requested later.

## Task completion report

For each task, report:
1. What was implemented.
2. Files created/changed.
3. Design/API evidence used.
4. Commands run and actual results.
5. Tests and analyzer status.
6. Known limitations and blockers.
7. Suggested next task (do not start it automatically).
