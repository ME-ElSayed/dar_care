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
the repository root:

```powershell
dart run melos run bootstrap
dart run melos run format
dart run melos analyze
dart run melos test --scope="*_app"
```

The analyzer checks every workspace package. The test command targets the
Patient and Caregiver apps. Both skip implicit dependency resolution; run
`bootstrap` after changing dependency manifests. The format script uses the
default Dart formatter across the workspace.

## Flutter apps

The development flavor is the default for IDE launches. To launch it from an
app directory:

```powershell
cd patient_app
flutter run --flavor dev
```

For the Patient app, copy `patient_app/.env.example` to `patient_app/.env`.
The local development API URL targets the Android emulator; change it to the
verified API host for your environment. The `.env` file is ignored by Git.

The current Android application IDs use temporary `com.example` values and must
be replaced before publishing. The Patient app follows the supplied Patient
Figma. Caregiver product screens remain out of scope until its designs and API
requirements are provided.
