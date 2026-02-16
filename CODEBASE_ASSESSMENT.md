# Food App Codebase Assessment & Recommended Next Steps

## Current State Summary

### Repository structure
- The repo contains two Flutter applications:
  - `food_delivery_customer` (actively scaffolded with app architecture and feature screens).
  - `food_delivery_rider` (still default Flutter counter template).

### Customer app (`food_delivery_customer`)
- Positive signs:
  - Uses modern Flutter stack (Riverpod, GoRouter, Dio, Firebase, Hive).
  - Has organized folder structure by feature (`auth`, `home`, `cart`, `checkout`, etc.).
  - Centralized theme and environment setup.
- Gaps:
  - App initialization still has placeholder comments for Firebase and Hive initialization.
  - Router contains placeholder redirect/auth guard logic.
  - Theme mode is hard-coded to `ThemeMode.light`.
  - OTP resend flow is not implemented.
  - README is still default scaffold text and does not describe project setup.

### Rider app (`food_delivery_rider`)
- Still in starter template state:
  - Default counter app UI and comments.
  - Older Dart SDK constraint (`>=2.18.2 <3.0.0`) than customer app (`>=3.0.0 <4.0.0`).
  - Default README text.
- This indicates the rider app has not yet entered product implementation phase.

## Risks if left as-is
- **Delivery risk:** customer app may look feature-rich but is not wired for production auth/storage/lifecycle behavior.
- **Platform risk:** rider app cannot share architecture or domain models yet, increasing future rework.
- **Maintenance risk:** two apps diverging in SDK/dependency baselines will increase CI and release complexity.
- **Onboarding risk:** default READMEs and missing runbooks slow team ramp-up.

## Recommended Action Plan

### Priority 0 (This week): foundation hardening
1. Implement initialization bootstrap in customer app:
   - Firebase init
   - Hive init/open boxes
   - controlled failure handling and fallback UX
2. Implement auth guard redirect logic in router.
3. Replace hard-coded `ThemeMode.light` with persisted user preference (SharedPreferences or Hive).
4. Update both READMEs with:
   - prerequisites
   - setup and run steps
   - env file expectations
   - known limitations and roadmap

### Priority 1 (Next 1–2 sprints): align apps and reduce rework
1. Decide rider app strategy now:
   - either begin full implementation using customer architecture patterns, or
   - temporarily scope rider app out and document this explicitly.
2. Upgrade rider app to Dart 3 compatible SDK range and modern lint config.
3. Create shared package/module strategy for common models and API client contracts (if both apps will coexist long-term).

### Priority 2 (Quality and reliability)
1. Introduce layered testing:
   - Widget tests for key screens and states.
   - Router/auth redirection tests.
   - Basic integration smoke tests for app startup and navigation.
2. Add CI pipeline checks:
   - `flutter analyze`
   - `flutter test`
   - formatting checks
3. Add crash/error reporting and structured logging policy.

## Suggested execution order
1. Stabilize customer bootstrap + auth flow.
2. Finalize rider app direction and technical baseline.
3. Add CI and tests.
4. Iterate on feature depth.

## Success criteria
- Customer app launches with initialized services and deterministic navigation/auth states.
- Rider app either has approved implementation plan with upgraded baseline or is explicitly parked.
- CI blocks regressions through analyze/test gates.
- Team documentation supports fast environment setup and contribution.
