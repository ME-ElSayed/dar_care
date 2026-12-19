# Dar Care

Dar Care is a Flutter monorepo containing independent Patient and Caregiver apps
and a small set of shared packages.

## Workspace

- `patient_app/` — Patient-facing Flutter app.
- `caregiver_app/` — Caregiver foundation shell. Product screens await separate
  designs and backend requirements.
- `packages/app_core/` — shared app-level primitives.
- `packages/design_system/` — shared UI package; Figma tokens and components are
  added from the approved handoff.
- `packages/networking/` — shared HTTP transport. API contracts are not included
  until verified against backend documentation.

The repository uses Dart Pub workspaces and Melos 8. Run workspace commands from
the repository root with `dart run melos <command>`.

## Flutter apps

The development flavor is the default for IDE launches. To launch it from an
app directory:

```powershell
cd patient_app
flutter run --flavor dev
```

The current Android application IDs use temporary `com.example` values and must
be replaced before publishing. The Patient app follows the supplied Patient
Figma. Caregiver product screens remain out of scope until its designs and API
requirements are provided.
