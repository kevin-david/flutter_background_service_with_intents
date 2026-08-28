# Resume — optional background-service wake lock

Created: 2026-08-28T1544Z
Updated: 2026-08-28T1600Z
Branch: `fix/optional-service-wakelock`

## Goal

Restructure the existing plugin draft PR into independently reviewable wake-lock and task-scoped service lifecycle commits.

## Accepted decisions

- Preserve `acquireWakeLock: true` as the compatibility default.
- Separate optional wake-lock behavior from bound-service and event-subscription support.
- Add native Android coverage for acquisition and release behavior.
- Rebase and force-push the existing draft PR branch.

## Completed

- Refreshed upstream and fork refs.
- Prepared the optional wake-lock API, guarded native acquisition and release, and native/Dart coverage as the first logical commit.

## Next action

Commit the optional wake-lock API, then stage the bound-service and early event-subscription support separately.

## Open decisions or blockers

- The native test requires a Flutter-hosted Gradle project. Direct library Gradle invocation cannot resolve Flutter embedding classes; run it through GitSync after the local dependency override is in place.

## Last focused verification

- `/Users/kevin/dev/flutter-3.35.2/bin/flutter test test/flutter_background_service_platform_interface_test.dart` — 2 tests passed.

## Pointers

- Issue / PR: https://github.com/kevin-david/flutter_background_service_with_intents/pull/1
- Transcript: none
- Other source of truth: `/Users/kevin/dev/brain/life/projects/android-battery-drain/2026-08-17-gitsync-wakelock.md`
