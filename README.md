# The Green Spa — Therapist Tablet (plain Flutter)

Plain Flutter rewrite of `thegreenspa_therapist_mobile/` (FlutterFlow project).
Started 2026-05-14. **Scaffold-only at this stage** — most logic still to port.

## Why a rewrite?

The FF project ran into repeated DSL limitations while implementing the
DESIGN.md visual refresh (full audit in
`../thegreen/CLAUDE.md` under "FF AI DSL — yang terbukti vs tidak"):

- Custom widget instantiation in page bodies — not supported
- Page orientation lock — manual only
- Asset upload — manual only
- Drag-drop in Designer — FF Designer is a Flutter Web canvas, not DOM,
  so Chrome MCP can't automate it
- 10-token limit on named text styles (no `displayLarge` etc.)
- Custom action invocation from button onTap — no DSL primitive

This app is **tablet-only**, no Firebase, mostly custom Dart code already.
Plain Flutter is the better long-term fit. The customer mobile app
(`thegreenspa_mobile`) stays on FF — its Firebase Auth/FCM/Firestore
integration is the part FF actually saves time on.

## Stack

| Concern | Choice |
|---|---|
| State | Riverpod (`flutter_riverpod` + `riverpod_annotation`) |
| Navigation | `go_router` |
| HTTP | `dio` |
| Storage | `shared_preferences` |
| QR scan | `mobile_scanner` |
| SVG | `flutter_svg` + `path_drawing` |
| Fonts | `google_fonts` (Fraunces, Plus Jakarta Sans, JetBrains Mono) |

## Run

```bash
cd thegreenspa_therapist_app
flutter pub get
flutter run        # any tablet emulator / connected device
```

First boot shows the **Splash** placeholder → tap Continue to walk through all
six screen stubs. Real logic lives behind `TODO(migration):` comments in each
screen file.

## Folder map

```
lib/
├── main.dart                     # entry: ProviderScope + portrait lock
├── app.dart                      # MaterialApp.router
├── core/
│   ├── api/
│   │   ├── api_client.dart       # baseAPI port (Dio, X-Device-Token, meta/data envelope)
│   │   ├── api_response.dart     # { isSuccess, data, errorMessage } envelope
│   │   └── endpoints.dart        # /tablet/sessions/* paths
│   ├── auth/
│   │   └── device_token_repository.dart   # SharedPreferences persist
│   ├── env/
│   │   └── app_constants.dart    # staging URL + storage keys
│   ├── models/
│   │   ├── meta.dart
│   │   ├── login_response.dart
│   │   ├── pairing_device.dart   # 3 structs: data, status, qr-token
│   │   ├── last_visited.dart
│   │   └── claim_session.dart    # 38-field session record
│   ├── router/
│   │   └── router.dart           # go_router with 7 named routes
│   └── theme/
│       ├── app_colors.dart       # DESIGN.md palette + Material 3 ColorScheme
│       ├── app_text_styles.dart  # display/headline/body/label + mono timer
│       └── app_theme.dart        # ThemeData with button/input/dialog tuning
├── features/
│   ├── splash/splash_screen.dart
│   ├── pairing/device_pairing_screen.dart
│   ├── scanner/qr_scanner_screen.dart
│   ├── body_preference/
│   │   ├── body_preference_screen.dart
│   │   ├── body_preference_display.dart
│   │   └── zones/
│   │       ├── body_zone.dart        # BodyZone + ZoneState
│   │       ├── male_zones.dart       # TODO: paste from FF widget
│   │       └── female_zones.dart     # TODO: paste from FF widget
│   ├── session/
│   │   ├── session_timer_screen.dart       # portrait variant
│   │   └── active_session_screen.dart      # landscape redesign (mockup 05a/b/c)
│   └── rating/session_rating_screen.dart
└── shared/
    └── widgets/
        └── placeholder_screen.dart   # used by every stub
```

## Migration checklist

Source FF project: `../thegreenspa_therapist_mobile/`. Reference design
spec: `../thegreenspa_therapist_mobile/DESIGN.md`.

### Foundation (this scaffold)

- [x] Folder structure
- [x] pubspec deps + analysis options
- [x] Theme: AppColors, AppTextStyles, AppTheme
- [x] Router (go_router, 7 routes)
- [x] API client (Dio, response envelope, X-Device-Token)
- [x] Data models (Meta, LoginResponse, PairingDevice×3, ClaimSession, LastVisited)
- [x] App constants (staging URL, pref keys)
- [x] DeviceTokenRepository (SharedPreferences)
- [x] 6 screen stubs that compile and navigate

### Per-feature port

For each FF source file, paste the body into the corresponding new Dart
file and replace `TODO(migration):` blocks. The custom widgets already
live in Dart in the FF repo, so the painters/state classes copy over
mostly unchanged — just rewire the API and state-management calls.

- [ ] **SplashScreen** — animate logo, check device token, route on result
  - Source: `lib/custom_code/widgets/splash_widget.dart` (13KB, dark sage gradient)
- [ ] **DevicePairing** — QR scan + PIN + POST /tablet/pair
  - Sources: `post_pairing_device.dart`, `get_device_fingerprint.dart`,
    `lib/device_pairing/device_pairing_widget.dart`
- [ ] **QrScanner** — full-viewport camera + claim flow
  - Sources: `post_claim_session.dart`, `get_tablet_status.dart`,
    `post_unpair_device.dart`, `lib/qr_scanner/qr_scanner_widget.dart`
- [ ] **BodyPreference** — port the big one
  - Sources: `lib/custom_code/widgets/body_preference.dart` (107KB),
    plus the two split zone files (already small enough to paste verbatim
    into `zones/male_zones.dart` + `female_zones.dart`)
  - `lib/custom_code/widgets/body_preference_male_zones.dart` (~35KB)
  - `lib/custom_code/widgets/body_preference_female_zones.dart` (~33KB)
- [ ] **SessionTimer** — portrait timer
  - Sources: `lib/custom_code/widgets/count_down_timer.dart` (25KB, dark theme),
    `post_start_session.dart`, `post_pause_session.dart`,
    `post_resume_session.dart`, `post_complete_session.dart`,
    `lib/session_timer/session_timer_widget.dart`
- [ ] **ActiveSession** — landscape redesign per DESIGN.md mockup 05a/b/c
  - Reference exports: `../thegreen/.knowledge/designs/exports/screens/05a-timer-running.png` and variants
  - State machine (running / paused / emergency-confirm)
  - Hold-to-confirm long-press animation
- [ ] **SessionRating** — 5 stars + comment + suggestion chips
  - Sources: `post_rate_session.dart`, `lib/session_rating/session_rating_widget.dart`

### Backend API surface (already shipped — no change needed)

The .NET API was cleaned up in `api-001`. Endpoints used by this app:

- `POST /tablet/pair`
- `GET /tablet/status`
- `POST /tablet/unpair`
- `POST /tablet/sessions/claim-by-code`
- `POST /tablet/sessions/start-by-code`
- `POST /tablet/sessions/pause-by-code`
- `POST /tablet/sessions/continue-by-code`
- `POST /tablet/sessions/complete-by-code`
- `POST /tablet/sessions/rate-by-code`
- `GET/PUT /tablet/sessions/{id}/body-preference`

All use the `{ meta: { success, code, message }, data: T }` envelope. The
20000/20100 success codes are handled in `ApiClient.request`.

### Assets to copy from FF project

- `../thegreenspa_therapist_mobile/assets/...` — copy fonts (if any) and
  app icons. Body silhouette SVGs are loaded by URL from FF asset storage
  (see `body_preference_display.dart`); to host them locally instead,
  download from FF and place in `assets/svg/`.

### Things to NOT bring across

- `FFAppState` — replaced with Riverpod providers
- `FFAppConstants` — replaced with `AppConstants`
- `lib/flutter_flow/*` codegen — not needed
- Firebase setup — therapist app has none

## Open questions

- **Production base URL** — `AppConstants.stagingBaseUrl` is staging only.
  Wire env var / Remote Config before release.
- **Body silhouette SVGs** — currently load from FF asset CDN. Decide
  whether to mirror locally to remove the FF dependency.
- **Old FF project lifetime** — keep `thegreenspa_therapist_mobile/`
  active until feature parity is hit, then archive (don't delete — keep
  for rollback).
