# Project Progress

## Feature 1: Application Foundation — Completed (2026-07-24)

Established the base architecture and design system for the Nova Bank
SDK demo app. No UI screens were built in this feature.

### What was built

- **Dependencies**: Added `get` (GetX) and `dio` to `pubspec.yaml`.
- **Design system** (`lib/core/theme/`):
  - `app_colors.dart` — full color palette (brand navy, surfaces, text,
    success/warning/error/info states, disabled state) extracted from
    the Design folder mockups.
  - `app_text_styles.dart` — typography scale (display, headline,
    title, body, label) matching the visual hierarchy in the designs.
  - `app_spacing.dart` — 4px-based spacing scale.
  - `app_radius.dart` — border radius scale matching the rounded-card
    visual language.
  - `app_shadows.dart` — soft card/modal shadow presets.
  - `app_theme.dart` — Material 3 `ThemeData` wiring all of the above
    into buttons, inputs, app bar, cards, bottom navigation, dividers.
- **Routing** (`lib/core/routes/`): GetX `AppRoutes` (route name
  constants) and `AppPages` (route registry), currently containing
  only the root bootstrap route.
- **Reusable widget** (`lib/core/widgets/brand_mark.dart`): the
  "Nova Bank" icon + wordmark lockup, since it recurs across multiple
  design screens (home dashboard header, agreement/status result
  screens).
- **App bootstrap** (`lib/core/root/root_view.dart`, `lib/main.dart`):
  `GetMaterialApp` configured with the theme and routing, rendering a
  minimal root view (`BrandMark` centered) to verify the pipeline
  compiles and runs. This is infrastructure only, not a feature
  screen — it will be replaced once the Home dashboard feature is
  built.
- **Assets**: `assets/images/` folder registered in `pubspec.yaml`,
  ready for future image assets. No image or SVG assets were bundled
  from the Design folder — see Assumptions below.
- **Folder structure**: `lib/features/home/` scaffolded with
  `presentation/`, `controllers/`, `services/`, `repositories/`,
  `models/`, `widgets/` subfolders, empty and ready for the Home
  dashboard feature.

### Design reference observed

The Design folder contains mockups for a loan restructuring flow
(Home dashboard, My Loans, Loan Details, Restructuring Request →
Review → Submitted → Status → Approved/Rejected/Cancelled, plus
confirmation modals) with a shared bottom navigation (Home, Loans,
Cards, Profile). These will be built out as individual features in
subsequent prompts.

### Assumptions made (smallest possible, per design rules)

- **Fonts**: No font files exist in the Design folder (only PNG
  screenshots). Typography uses the platform default font family. If
  a brand font is supplied later, it only needs to be set once in
  `AppTextStyles._fontFamily`.
- **Image/SVG assets**: The Design folder contains full-screen
  reference mockups (phone-frame screenshots) and a few disconnected
  Figma export crops, not clean standalone icon/image assets. All
  icons in the mockups are achievable with Material icons, so no
  image or SVG assets were bundled, and `flutter_svg` was not added
  as a dependency. The `assets/images/` folder is registered and
  ready if real image assets are provided later.
- **Color values**: Exact hex values were visually estimated from the
  mockups (no design tokens/style guide file was provided). These
  should be treated as close approximations and can be refined if an
  authoritative style guide becomes available.

### Verification

- `flutter analyze` — no issues found.
- `flutter test` — smoke test passes (app boots, renders theme +
  brand mark via GetX routing).

### Next steps

Completed — superseded by Feature 2.

## Feature 2: Initial User Flow — Completed (2026-07-24)

Built the Splash → Home flow. The Design folder has no Welcome screen,
so per the "if applicable" instruction it was skipped entirely.

### What was built

- **Splash** (`lib/features/splash/`): `SplashController` shows the
  brand mark briefly (1.4s) then calls `Get.offAllNamed(AppRoutes.home)`.
  `SplashView` reuses the `BrandMark` widget on `AppColors.background`
  — the same treatment the mark receives everywhere it appears in the
  design (no dedicated splash mockup exists, so no new visual language
  was invented for it).
- **Home dashboard** (`lib/features/home/`): rebuilt to match
  `design/div.frame-wrap (1).png` exactly — greeting header with
  notification bell, navy "Total Balance" card (with show/hide toggle,
  available balance, monthly spending), "Quick Actions" row (Transfer,
  Pay Bills, Scan QR, History — visual only, no destination screens
  exist yet), and "My Accounts" list (Current Account, Savings
  Account).
  - `models/`: `AccountModel`, `HomeDashboardModel`.
  - `services/home_service.dart`: returns local mocked data
    (`HomeService`), standing in for a future API call.
  - `repositories/home_repository.dart`: thin pass-through, ready to
    swap the service for a real Dio-backed one later without touching
    the controller.
  - `controllers/home_controller.dart`: loads the dashboard on init,
    exposes `isBalanceVisible` toggle. No business logic in widgets.
  - `widgets/`: `BalanceSummaryCard`, `QuickActionButton` (reused 4x),
    `AccountListTile` (reused 2x).
- **Reusable nav bar** (`lib/core/widgets/app_bottom_nav_bar.dart`):
  the 4-tab Home/Loans/Cards/Profile bar that appears identically
  across multiple design screens. Only the Home tab is wired; the
  others are inert (`onTap: (_) {}`) since no destination screens
  exist yet — per "do not create routes for future features."
- **Routing**: `AppRoutes`/`AppPages` now register `splash` and `home`.
  The temporary Feature 1 bootstrap (`lib/core/root/`) was retired, as
  documented in Feature 1's own notes ("will be replaced once the
  first feature screen is built") — this is completing that
  documented plan, not modifying a finished feature screen.
  `main.dart`'s `initialRoute` now points at Splash.

### Assumptions made

- Mocked Home data mirrors the exact figures shown in the design
  mockup (balance 23,450.75 JOD, accounts 12,400 / 11,050 JOD, etc.)
  rather than invented numbers.
- The prompt's "Home Screen (Loan Summary)" is the design's actual
  Home Dashboard screen (account balances + quick actions), not a
  loan-specific summary — no such screen exists in the Design folder;
  loan data lives on the separate "My Loans"/"Loan Details" screens,
  out of scope for this feature.
- Notification bell and Quick Actions icons are static/non-functional
  since none of their destination screens exist in the Design folder.

### Verification

- `flutter analyze` — no issues found.
- `flutter test` — passes (Splash renders brand mark, then navigates
  to Home and renders dashboard content).
- Ran on the Android emulator (`flutter run -d emulator-5554`): build
  succeeded, app installed and launched, Splash → Home navigation
  fired, dashboard rendered without runtime exceptions.

### Next steps

Completed — superseded by Feature 3.

## Feature 3: Loan Details — Completed (2026-07-24)

Built the Loan Details screen matching `design/div.frame-wrap (3).png`
(Eligible for Restructuring) and `design/div.frame-wrap (4).png`
(Under Review) — two status states of the same screen.

### What was built

- **New shared widgets** (`lib/core/widgets/`), extracted because the
  patterns they cover recur across many screens in the design set:
  - `detail_app_bar.dart` — the rounded back-button + bold title
    header used at the top of nearly every secondary screen.
  - `status_badge.dart` — the pill-shaped colored status label
    (success/warning/error/neutral variants) used for loan and
    application statuses throughout the design.
  - `key_value_row.dart` — the label-left/value-right row used inside
    every info card (loan info, agreement details, application
    status).
- **New shared utils** (`lib/core/utils/`): `CurrencyFormatter`
  (thousands-separated amounts) and `DateFormatter` ("25 August
  2026" style). Used by the new Loan Details code; Home's existing
  private formatting method was left untouched per "never modify a
  previously completed feature unless instructed" (see Assumptions).
- **Loan Details feature** (`lib/features/loan_details/`):
  - `models/`: `LoanStatus` enum (`eligibleForRestructuring`,
    `underReview` — exactly the two states shown on this screen) and
    `LoanDetailsModel`.
  - `services/loan_details_service.dart`: mocked `LoanDetailsService`
    returning a realistic Home Loan matching the design's figures
    exactly (15,000 JOD remaining, 20,000 JOD original, 5.25%, 420
    JOD/month, 48 months, dated payment/start dates).
  - `repositories/loan_details_repository.dart`: thin pass-through,
    ready to swap in a real Dio-backed service later.
  - `controllers/loan_details_controller.dart`: loads the loan on
    init; exposes `onPrimaryActionPressed()` as the wired hook for the
    "Restructure Loan" / "Track Restructuring" button.
  - `widgets/`: `LoanSummaryCard` (icon + name + status badge +
    remaining balance) and `LoanInfoCard` (the 6-row info card),
    feature-local since each is used once here.
  - `presentation/loan_details_view.dart`: assembles the screen,
    switching badge/button label/helper text based on `LoanStatus`.
- **Navigation**: `AppRoutes.loanDetails` / `AppPages` registered.
  Home's bottom nav "Loans" tab (previously an inert no-op, by design
  from Feature 2) now navigates to Loan Details — see Assumptions.
  The primary action button is wired to
  `controller.onPrimaryActionPressed()`, which is currently a no-op:
  the Restructuring Request/Track screens are a separate future
  feature and were intentionally not built, per this feature's scope.

### Assumptions made

- **Entry point from Home**: the design's actual Home Dashboard has
  no loan card to tap (only accounts), and building the "My Loans"
  list screen was out of scope for this feature. The bottom nav
  "Loans" tab was wired directly to the single mocked loan's Loan
  Details screen as the closest faithful entry point satisfying
  "opens loan details from the Home screen." This is an interim
  wiring and is expected to change once "My Loans" is built.
- **Loan status shown**: the mocked loan uses
  `LoanStatus.eligibleForRestructuring` (matching Home Loan's state on
  the "My Loans" list mockup and "Version 1" of this screen). The
  screen still fully supports rendering the `underReview` state
  (badge, button label, helper text), since that is explicitly shown
  as "Version 2" of the same design — this isn't an invented field,
  just not exercised by the single mocked loan instance.
- **Primary action button**: per "wire the navigation only, do not
  build the destination screen," the button calls
  `controller.onPrimaryActionPressed()`, which is currently empty.
  No route/page was created for the Restructuring destination, to
  avoid the "no routes for future features" rule and a runtime
  "unknown route" crash on tap.

### Verification

- `flutter analyze` — no issues found.
- `flutter test` — existing suite still passes unchanged.
- Not re-verified on a live device/emulator this round (the prior
  Android emulator run in Feature 2 took ~10 minutes on first Gradle
  build); relied on `flutter analyze`, `flutter test`, and a careful
  line-by-line comparison against both Loan Details mockups instead.

### Self-review

- Matches design: layout, colors, typography, card structure, button
  style, status badge colors, and both status variants all verified
  against `div.frame-wrap (3).png` / `(4).png`.
- No previously completed feature was modified except the single
  documented, explicitly-required change: Home's bottom nav `onTap`
  no-op became a real navigation call (its designed extension point
  per Feature 2's own notes).
- No duplicated widgets: reused `DetailAppBar`, `StatusBadge`,
  `KeyValueRow` are new, generic, and not copies of existing Home
  widgets.
- Project compiles: `flutter analyze` clean, `flutter test` passing.
- No unnecessary code: no unused imports/fields; the no-op action
  handler is intentional per the "don't build the destination" rule
  and is documented, not dead code left by accident.

### Next steps

Completed — superseded by Feature 4.

## Feature 4: Request Restructure — Completed (2026-07-24)

Built the Request Restructure form, matching `design/div.phone (1).png`
exactly. Triggered from Loan Details' "Restructure Loan" button.

### What was built

- **New dependency**: `file_picker` — added specifically because this
  feature explicitly requires "real document selection using a file
  picker"; not achievable with the previously-listed stack alone.
- **New shared widget** (`lib/core/widgets/pill_tag.dart`): the small
  dot-less pill used for "Required"/"Optional" and file-type chips
  ("PDF", "Max 10 MB"). Distinct from the existing `StatusBadge`
  (which always shows a colored dot) — this tag style has no dot in
  the design. Reused 2x on this screen (title badges) plus 6x for the
  type chips.
- **Request Restructure feature** (`lib/features/request_restructure/`):
  - `models/`: `RestructureRequestPayload` (the exact 2-field backend
    body) and `RestructureSubmissionResult` (mocked response shape).
  - `services/request_restructure_service.dart`: mocked `submit()`,
    returning the same reference number (`LR-2026-004582`) used
    elsewhere in the design's mocked data for consistency.
  - `repositories/request_restructure_repository.dart`: thin
    pass-through, ready for a real Dio-backed implementation.
  - `controllers/request_restructure_controller.dart`: all form state
    and validation (restructuring type, reason, both file picks,
    `isFormValid`, submit handling). No business logic in widgets.
  - `widgets/document_upload_card.dart`: the upload dropzone, reused
    for both "Additional Supporting Documents" and "Salary Statement"
    — same visual pattern, different copy/required-state/selected
    file. Renders an empty "tap to upload" state and a "selected
    file" state (icon + filename + green check), the latter styled
    after the "Uploaded Documents" row pattern shown on the (out of
    scope) Review Request mockup, since no "file selected" state of
    *this* screen exists in the Design folder.
  - `presentation/request_restructure_view.dart`: assembles the form
    — subtitle, restructuring type dropdown, reason text area, both
    upload cards, and the disabled-until-valid "Continue" button
    (using the theme's existing disabled styling from Feature 1).
- **Document handling**: both files are picked via `FilePicker.pickFiles`
  restricted to the exact extensions shown in the design (Supporting:
  PDF/JPG/PNG/DOCX; Salary Statement: PDF only), held as `PlatformFile`
  in local `Rxn` state only, and never read into memory for upload or
  passed to the service/repository/request payload.
- **Navigation**: `AppRoutes.requestRestructure` registered. Loan
  Details' `onPrimaryActionPressed()` (previously a no-op, per
  Feature 3's own documented plan) now navigates here when the loan is
  `eligibleForRestructuring`; the "Track Restructuring" path
  (`underReview`) remains a no-op since its destination is out of
  scope. "Continue" validates and calls the mocked repository, then
  intentionally does not navigate further — the Review screen is a
  separate future feature, per this feature's explicit scope.

### Assumptions made

- **Restructuring type options**: the Design folder never shows the
  dropdown open. The only concrete value evidenced anywhere is
  "Easy Pay" (shown as the selected chip on the out-of-scope Review
  Request screen), so the dropdown offers exactly that one option
  rather than inventing additional types.
- **Field requiredness**: "Restructuring Type" and "Tell us about your
  situation" have no Optional/Required badge in the design, unlike
  the two upload sections. Since they map directly to the two
  required backend fields (`restructuringType`, `reasonOfRestructure`),
  they're treated as required for the Continue button to enable — the
  one concrete validation UI actually shown in the design is the
  disabled Continue button in the empty-form screenshot, so no
  additional inline error-message UI was invented.
- **Salary statement size limit**: the design shows "Max 10 MB" as
  informational chip text. Since `file_picker` exposes file size for
  free and the OS picker can't enforce this itself, the controller
  checks it after selection and shows a `Get.snackbar` if exceeded —
  a standard transient system affordance, not a new persistent UI
  element.
- **"Selected file" visual state**: not shown for this screen in the
  Design folder; built by reusing the file-row visual language from
  the Review Request mockup's "Uploaded Documents" list (icon +
  filename + green check) rather than inventing new visual language.

### Verification

- `flutter analyze` — no issues found.
- `flutter test` — existing suite still passes unchanged.
- `flutter build apk --debug` — **succeeded**, confirming the app
  compiles with the newly added native `file_picker` plugin (not just
  static analysis), since this is the first feature to add a plugin
  with platform-specific code.

### Build issue encountered and fixed

`file_picker` `^11.0.2` (the latest at the time) failed to build on
Android: `GeneratedPluginRegistrant.java: cannot find symbol
FilePickerPlugin`. Root cause (confirmed via the plugin's public
issue tracker): this Flutter template defaults to AGP 9 with
"Built-in Kotlin" explicitly disabled
(`android.builtInKotlin=false` in `android/gradle.properties`, set by
the Flutter tool itself), but `file_picker` 11.0.2's Android
`build.gradle` decides whether to apply the Kotlin Gradle Plugin
purely from the AGP version number, not from that property — so on
AGP 9 it skips applying Kotlin entirely and its Kotlin sources never
compile. This is an open upstream bug, not an issue in this app's
code. **Fix**: pinned `file_picker` to `10.3.10` in `pubspec.yaml`,
the last version confirmed to unconditionally apply
`org.jetbrains.kotlin.android` in its build script, and adjusted
`RequestRestructureController` to that version's API
(`FilePicker.platform.pickFiles(...)` instead of the newer static
`FilePicker.pickFiles(...)`). Revisit this pin once `file_picker`
ships a proper AGP 9 fix upstream.

### Self-review

- Matches design: dropdown, textarea, both upload sections (badges,
  helper text, type chips, dropzone), and disabled/enabled Continue
  button all verified against `div.phone (1).png`.
- No previously completed feature was modified except the single
  explicitly-required change: Loan Details' `onPrimaryActionPressed()`
  no-op became real navigation for the eligible-loan case (its
  designed extension point, and this feature's own stated trigger).
- No duplicated widgets: `PillTag` and `DocumentUploadCard` are new
  and not copies of existing components; `DetailAppBar` was reused
  as-is from Feature 3.
- Project compiles: `flutter analyze` clean, `flutter test` passing,
  debug APK build verified successful end-to-end (not just analysis).
- No unnecessary code: no unused imports; the Review-screen
  navigation gap after "Continue" is intentional and documented, not
  an oversight.

### Next steps

Completed — superseded by Feature 5.

## Feature 5: Submission Confirmation — Completed (2026-07-24)

Built the success screen matching `design/div.phone (3).png`
("Request Submitted Successfully"), reached immediately after a
successful Request Restructure submission.

### What was built

- **New shared widgets** (`lib/core/widgets/`):
  - `info_banner.dart` — the light-blue notice box (navy circle "i"
    icon + text) that recurs across many screens in the design; this
    is its first actual use.
  - `status_badge.dart` — extended with a new `info` variant (light
    blue bg, navy text) for the "Submitted" pill shown as "Current
    Status", reusing the same colors as `InfoBanner` rather than
    inventing a new palette entry.
- **Data flow**: `RestructureSubmissionResult` (Feature 4) extended
  with `status`, `estimatedReviewTime`, `nextStepMessage` — the
  additional content this screen displays, all part of the same mocked
  `POST /requestRestructure` response rather than a new data source.
  `RequestRestructureController.onContinuePressed()` now navigates
  here on success via `Get.offNamed(..., arguments: result)` instead
  of stopping after the mocked submit call.
- **Submission Confirmation feature**
  (`lib/features/submission_confirmation/`):
  - `controllers/submission_confirmation_controller.dart`: reads the
    result from `Get.arguments`, exposes `copyReferenceNumber()`
    (real clipboard copy via `Clipboard.setData`), and the two button
    handlers.
  - `widgets/icon_info_row.dart`: the icon + label-above-content row
    used 3x in the "Review Information" card (review time, status
    badge, next-step paragraph) — feature-local since it's only used
    here.
  - `presentation/submission_confirmation_view.dart`: assembles the
    icon, success check, heading/subtext, reference card (with copy
    button), review info card, info banner, and both buttons. No
    `DetailAppBar` — this screen has no back button/header in the
    design, unlike every other screen built so far.
- **Navigation**: `AppRoutes.submissionConfirmation` registered.
  "Track Application" (primary button) is wired to a no-op — its
  destination (Application Status) is explicitly out of scope. "Back
  to Home" is **fully wired** (`Get.offAllNamed(AppRoutes.home)`)
  since Home already exists; this isn't "building a destination
  screen," just linking to one that's already built.

### Assumptions made

- **Top overlapping text artifact**: the design mockup shows the info
  banner's text duplicated, faded, and overlapping the status bar/icon
  at the very top of the frame — identical text to the properly-placed
  info banner further down. This doesn't match the pattern of any
  other screen and only makes sense as a Figma export/scroll-capture
  artifact, not intentional UI, so it was not implemented. Everything
  else on the screen was built as shown.
- **Composite document icon**: the large circle's icon (document with
  a small badge) is a custom illustration in the design; approximated
  with the closest available Material icon
  (`Icons.description_outlined`), consistent with Feature 1's
  documented approach to icons since no icon assets were provided.

### Verification

- `flutter analyze` — no issues found.
- `flutter test` — existing suite still passes unchanged.
- `flutter build apk --debug` — succeeded (the `file_picker`/AGP 9
  fix from Feature 4 remains in effect; no new native issues).

### Self-review

- Matches design: icon, checkmark, heading, subtext, reference card
  with copy button, review information card (all 3 rows), info
  banner, and both buttons verified against `div.phone (3).png`,
  excluding the export artifact noted above.
- No previously completed feature was modified except the single
  explicitly-required change: `RequestRestructureController`'s
  post-submit behavior now navigates here (this feature's own stated
  trigger), plus the additive (non-breaking) extension of
  `RestructureSubmissionResult`.
- No duplicated widgets: `InfoBanner` and `IconInfoRow` are new;
  `StatusBadge`'s new variant reuses existing colors rather than
  duplicating badge logic.
- Project compiles: `flutter analyze` clean, `flutter test` passing,
  debug APK build verified successful end-to-end.
- No unnecessary code: no unused imports; "Track Application" no-op
  is intentional and documented, not an oversight.

### Next steps

Completed — superseded by Feature 6.

## Feature 6: Track Your Request — Completed (2026-07-24)

Built the Application Status screen matching `design/div.screen.png`
exactly, reachable from both trigger points named in the prompt.

### What was built

- **Track Request feature** (`lib/features/track_request/`):
  - `models/timeline_step.dart`: `TimelineStepStatus` enum
    (`completed`/`current`/`upcoming` — exactly the 3 states shown)
    and `TimelineStep`.
  - `models/track_request_model.dart`: the full screen's data shape
    (loan name, application status, reference, dates, timeline,
    latest update, what's-next list).
  - `services/track_request_service.dart`: mocked
    `fetchTrackingStatus`, reusing the same reference number
    (`LR-2026-004582`) as Features 4/5 — the same application, now
    under review.
  - `repositories/track_request_repository.dart`: thin pass-through.
  - `controllers/track_request_controller.dart`: loads the tracking
    status on init; `onCancelRequestPressed()` is a documented no-op
    (its confirmation modal and result screen are out of scope);
    `onBackToLoanDetailsPressed()` is fully wired since Loan Details
    already exists.
  - `widgets/request_timeline.dart`: the vertical progress timeline
    (icon circles + connecting lines + title/badge/subtitle per
    step) — a new pattern, reused 3x within this screen.
  - `widgets/bullet_item.dart`: the small dot + text row, reused 3x
    for "What's Next?".
  - `presentation/track_request_view.dart`: assembles the summary
    card (loan/status badge + `KeyValueRow` x3, reusing Feature 3's
    widget), timeline card, latest update card, what's-next card, and
    both buttons.
- **Navigation — both trigger points wired**:
  - `SubmissionConfirmationController.onTrackApplicationPressed()`
    (previously a no-op) now navigates here.
  - `LoanDetailsController.onPrimaryActionPressed()` gained the
    `underReview` branch (previously only handled
    `eligibleForRestructuring`), navigating here for a loan already
    under review.
- **Reused as-is**: `DetailAppBar`, `KeyValueRow`, `StatusBadge`
  (`warning` for the top badge, `success`/`info`/`neutral` for the
  three timeline step badges — no new variants needed).

### Assumptions made

- **"Track Your Request" button naming**: the prompt refers to a
  "Track Your Request" button on Loan Details, but the design's actual
  under-review Loan Details mockup labels this button "Track
  Restructuring" (verified in Feature 3). Treated as the same button;
  the design's exact label was kept rather than renamed, per "follow
  the design exactly."
- **Under-review entry point not manually exercisable**: the single
  mocked loan in `LoanDetailsService` is `eligibleForRestructuring`
  (matching Feature 3's established mock, itself matching the "My
  Loans" list mockup), so clicking through Loan Details today only
  reaches Request Restructure, not this screen. The `underReview`
  navigation branch is still correctly implemented for when a loan in
  that state exists — this screen is directly reachable today via
  Submission Confirmation's "Track Application" button.
- **Cancel Request**: wired to a documented no-op, since its
  confirmation modal and the "Request Cancelled" result screen are
  both explicitly out of scope for this feature.

### Verification

- `flutter analyze` — no issues found.
- `flutter test` — existing suite still passes unchanged.
- `flutter build apk --debug` — succeeded.

### Self-review

- Matches design: summary card, timeline (all 3 steps, connecting
  line colors, badges), latest update card, what's-next card, and
  both buttons verified against `div.screen.png`.
- No previously completed feature was modified except the two
  explicitly-required trigger-point wirings (Submission Confirmation
  and Loan Details), both this feature's own stated entry points.
- No duplicated widgets: `RequestTimeline` and `BulletItem` are new;
  `DetailAppBar`/`KeyValueRow`/`StatusBadge` reused as-is with no
  modifications.
- Project compiles: `flutter analyze` clean, `flutter test` passing,
  debug APK build verified successful end-to-end.
- No unnecessary code: no unused imports; the Cancel Request no-op and
  the unreachable-today `underReview` branch are both intentional and
  documented, not oversights.

### Next steps

Completed — superseded by Feature 7.

## Feature 7: Cancel Request — Completed (2026-07-24)

Built the full Cancel Request flow: confirmation bottom sheet
(`design/div.phone (10).png`) and the "Request Cancelled" result
screen (`design/div.phone (8).png`), triggered from Track Your
Request's "Cancel Request" button (previously a documented no-op from
Feature 6).

### What was built

- **`InfoBanner` extended** (`lib/core/widgets/info_banner.dart`) with
  an optional bold `title` line, needed for the "What's Next?" banner
  on the Cancelled screen — backward-compatible; every existing call
  site (Feature 5) is unaffected since `title` defaults to `null`.
- **Cancel Request feature** (`lib/features/cancel_request/`):
  - `models/cancel_request_result.dart`,
    `services/cancel_request_service.dart` (mocked),
    `repositories/cancel_request_repository.dart`: the same
    three-layer pattern as every prior feature.
  - `presentation/cancel_request_sheet.dart`: the confirmation bottom
    sheet (grabber handle, warning icon, heading, body text, "Keep
    Request" / "Yes, Cancel Request" buttons). Presentation-only —
    reads `TrackRequestController`'s state and calls its methods
    rather than holding its own logic.
  - `controllers/cancel_request_result_controller.dart` +
    `presentation/cancel_request_result_view.dart`: the full
    "Request Cancelled" screen — brand mark header (reusing
    `BrandMark`, matching this specific mockup, unlike Submission
    Confirmation which had no header), icon, "Cancelled" badge,
    heading/subtext, "Application Details" card (reusing
    `KeyValueRow`), the extended `InfoBanner`, and both buttons.
- **`TrackRequestController` extended**: added `isCancelling`,
  `onCancelRequestPressed()` (now opens the sheet via
  `Get.bottomSheet`, replacing Feature 6's no-op), and
  `confirmCancelRequest()` (calls the mocked cancel repository,
  dismisses the sheet, then `Get.offNamed` to the result screen with
  arguments — replacing Track Request in the stack so the user can't
  navigate back to a stale "under review" screen).
- **Navigation**: `AppRoutes.requestCancelled` registered. Both result
  screen buttons are fully wired to already-built screens —
  "Back to Home" (`Get.offAllNamed`) and "View Loan Details"
  (`Get.offNamed`) — not "building a destination," just linking to
  existing ones, same as Feature 5/6's precedent.

### Assumptions made

- **"Update the mocked request state"**: interpreted as the cancel
  service producing a proper "Cancelled" result for *this* request
  (displayed on the result screen) — not as introducing a new
  cross-screen shared store. No prior feature persists mocked state
  across screens either (every screen fetches its own fresh mock on
  load), so adding one only for this feature would be an
  inconsistent, disproportionate architecture change for a demo with
  no real backend. Practically, this is moot here anyway: the loan's
  mocked status is already `eligibleForRestructuring`, which is
  exactly what it should revert to per the design's own copy ("your
  existing loan agreement remains unchanged") — see
  BACKEND_REQUIREMENTS.md's Feature 7 notes for the full reasoning.
- **Result screen icon**: approximated with the same simplified
  single Material icon approach as Feature 5 (documented there),
  rather than reproducing the custom document+badge illustration.

### Verification

- `flutter analyze` — no issues found.
- `flutter test` — existing suite still passes unchanged.
- `flutter build apk --debug` — succeeded.

### Self-review

- Matches design: confirmation sheet (icon, heading, body, both
  buttons) and result screen (brand header, icon, badge, heading,
  subtext, details card, info banner, both buttons) verified against
  `div.phone (10).png` and `div.phone (8).png`.
- No previously completed feature was modified except the single
  explicitly-required change: `TrackRequestController`'s Cancel
  Request no-op became the real confirm/cancel flow (its own stated
  trigger from Feature 6).
- No duplicated widgets: `CancelRequestSheet` is new;
  `BrandMark`/`KeyValueRow`/`InfoBanner`/`StatusBadge` all reused
  as-is or via backward-compatible extension.
- Project compiles: `flutter analyze` clean, `flutter test` passing,
  debug APK build verified successful end-to-end.
- No unnecessary code: no unused imports; the cross-screen mocked
  state decision is a documented judgment call, not an oversight.

### Next steps

Completed — see the architecture refactor below, which revisits the
"no cross-screen shared state" call made here.

## Refactor: Shared Mocked Application State — Completed (2026-07-24)

Requested before starting the next feature. Introduces one in-memory,
session-scoped source of truth for the demo customer's loan +
restructuring request, replacing the independent per-screen mocks
each feature previously hardcoded. This directly supersedes Feature
7's "no cross-screen shared store" note above — that call was correct
for Feature 7 alone (cancellation reverting to the loan's
already-default state), but returning to Loan Details after a fresh
*submission* genuinely needed shared state to show Under Review, which
no prior feature's mocks supported.

### What changed

- **`lib/core/state/`** (new): the shared state now lives in `core`,
  not any one feature, since it's genuinely cross-feature domain data.
  - `loan_status.dart`: `LoanStatus` enum, **moved** here from
    `features/loan_details/models/` (that location put the shared
    state in a dependency-direction bind — a `core` service can't
    import from a feature). All 4 previous importers
    (`loan_details_model.dart`, `loan_details_controller.dart`,
    `loan_summary_card.dart`, `loan_details_view.dart`) now import
    from `core/state` instead; no behavior change.
  - `request_tracking_stage.dart`: `RequestTrackingStage` enum
    (currently only `underReview` is reachable — documented as
    architecture-readiness, not an invented workflow step, since no
    Approved/Rejected flow has been built).
  - `restructuring_request_snapshot.dart`: `RestructuringRequestSnapshot`
    (reference number, submitted date, tracking stage) — the "active
    request" data shared across features.
  - `mocked_application_state.dart`: `MockedApplicationState extends
    GetxService`, holding `loanStatus` (Rx) and `activeRequest` (Rxn),
    with `recordSubmission()` and `recordCancellation()` as the only
    two mutations — mirroring exactly the two mocked backend calls
    that would change this data for real
    (`POST /requestRestructure`, `POST /cancelRestructure`).
  - Registered once, permanently, in `main.dart` before `runApp` —
    in-memory only, never persisted; a fresh app launch resets it.
- **`lib/core/utils/date_formatter.dart`**: added `formatShort()`
  ("22 Jul 2026") alongside the existing `formatLong()` ("22 July
  2026") — both formats are shown in the design (summary cards use
  long, the timeline's completed-step date uses short), and dates are
  now computed from the real mocked submission time instead of a
  fixed literal.
- **Existing services updated to read/write the shared state instead
  of hardcoding their own copy** (each gained a
  `MockedApplicationState` constructor dependency, same DI pattern as
  every repository):
  - `LoanDetailsService`: `status` now reads `_appState.loanStatus.value`
    instead of always returning `eligibleForRestructuring`.
  - `RequestRestructureService`: `submit()` now calls
    `_appState.recordSubmission()` and builds its result from the
    returned snapshot instead of a hardcoded reference/date.
  - `TrackRequestService`: dates now come from
    `_appState.activeRequest.value!.submittedAt` (formatted), not a
    fixed "22 July 2026" literal.
  - `CancelRequestService`: `cancel()` now calls
    `_appState.recordCancellation()` after building its result.
  - `TrackRequestController`: sources the reference number to pass to
    both repositories from `_appState.activeRequest.value!` instead of
    its own hardcoded `_mockedRequestId` constant (removing a 4th
    independent copy of the same literal).
- **`AppPages` bindings updated** to inject `MockedApplicationState`
  (via `Get.find()`, already permanently registered) into the 4
  services above.

### Verified end-to-end lifecycle (manual trace, matches the request)

Loan Details (Eligible, "Restructure Loan") → submit a request →
Submission Confirmation → Track Application → Loan Details revisited
via Home/Loans tab now shows **Under Review** and **"Track
Restructuring"** as the primary action → Track Request → Cancel
Request → confirmed → Request Cancelled → View Loan Details now shows
**Eligible for Restructuring** and **"Restructure Loan"** again. The
active request (reference number, submitted date) is identical across
Submission Confirmation and Track Request throughout, and is only
cleared by the explicit cancel action.

### Explicitly out of scope, per the request

- No persistence (`SharedPreferences`, files, etc.) — confirmed no
  such dependency was added; state is a plain in-memory `GetxService`.
- No UI changes — every screen renders exactly the same widgets with
  the same styling; only *which* mocked values flow into them changed.
- No backend contract changes — `BACKEND_REQUIREMENTS.md` is
  untouched by this refactor; all 4 documented endpoints keep their
  existing request/response shapes. This refactor is purely about how
  the Dart mocks simulate those contracts internally.

### Verification

- `flutter analyze` — no issues found.
- `flutter test` — existing suite still passes unchanged.
- `flutter build apk --debug` — succeeded.

### Self-review

- Behavior-preserving where nothing should differ (Home, Splash,
  Request Restructure form validation, all visual styling) — only the
  loan/request lifecycle now behaves dynamically as requested.
- No duplicated state: exactly one `MockedApplicationState` instance
  for the whole session; every service reads/writes through it rather
  than keeping its own copy.
- Correct dependency direction restored: `LoanStatus` moved out of a
  feature folder into `core`, since a `core` service depending on a
  `feature` model would have inverted the intended architecture.
- Project compiles: `flutter analyze` clean, `flutter test` passing,
  debug APK build verified successful end-to-end.
- No unnecessary code: the single-value `RequestTrackingStage` enum
  is a deliberate, documented architecture-readiness choice, not
  speculative over-engineering — it exists because the request
  explicitly asked for "current tracking stage" as a shared-state
  field.

### Next steps

Completed — superseded by Feature 8.

## Feature 8: Additional Information — Completed (2026-07-24)

Built the Additional Information screen matching `design/div.phone (4).png`
exactly, reached when a restructuring request has been flagged by the
(mocked) backend as needing more information from the customer.

### What was built

- **Shared state extended** (`lib/core/state/`), reusing
  `MockedApplicationState` rather than introducing a second store, per
  instructions:
  - `RequestTrackingStage` gained `additionalInformationRequired`
    alongside the existing `underReview`.
  - `MockedApplicationState.flagAdditionalInformationRequired()` — the
    designated integration point simulating the backend flag (see
    Assumptions).
  - `MockedApplicationState.recordAdditionalInformationSubmitted()` —
    called after a successful submission; returns the request to
    Under Review, exactly as required.
- **Two existing widgets generalized and promoted to `core/widgets/`**
  (both were feature-owned but now genuinely cross-feature):
  - `DocumentUploadCard` (was in `request_restructure/widgets/`):
    `isRequired` and `helperText` are now optional — Additional
    Information's upload section has neither a Required/Optional
    badge nor a helper paragraph, unlike Request Restructure's two
    upload sections. Fully backward-compatible; Request Restructure's
    existing usage is unchanged.
  - `CancelRequestSheet` (stayed in `cancel_request/presentation/`,
    since it's still conceptually that feature's UI, just now
    imported by two others): changed from a
    `GetView<TrackRequestController>` to a plain widget taking
    `isCancelling` (as the `RxBool` itself, so it stays reactive),
    `onKeep`, and `onConfirm` — no longer tied to one controller type,
    so both `TrackRequestController` and the new
    `AdditionalInformationController` can show it.
- **New shared utils** (`lib/core/utils/`):
  - `pdf_document_picker.dart`: the pick-PDF + size-check + snackbar
    logic, extracted since Additional Information needed the exact
    same behavior as Request Restructure's Salary Statement upload.
    Request Restructure's existing `pickSalaryStatement()` was **left
    unchanged** (not retrofitted to the new util) to strictly honor
    "never modify a previously completed feature unless instructed" —
    this is a small, intentional, documented duplication.
  - `app_bottom_sheet.dart`: the `Get.bottomSheet(...)` styling
    boilerplate, extracted since it's now called from two controllers.
- **Additional Information feature**
  (`lib/features/additional_information/`):
  - `models/additional_information_request.dart`: `requestedDocument`
    + `reason` — exactly the two fields the design shows, nothing
    invented.
  - `services/`, `repositories/`: mocked, matching the established
    3-layer pattern; `submit()` calls
    `_appState.recordAdditionalInformationSubmitted()`.
  - `controllers/additional_information_controller.dart`: loads the
    request, handles the document pick + 10 MB PDF-only validation
    (reusing `PdfDocumentPicker`), submit (disabled until a file is
    attached), and the same Cancel Request flow as Track Your Request
    (reusing `CancelRequestSheet`/`CancelRequestRepository` — no new
    cancel logic invented).
  - `widgets/action_required_card.dart`: the orange-bordered alert
    card (icon, "Action Required" badge, heading, body) — feature-local,
    used once.
  - `widgets/labeled_text_block.dart`: the stacked label/value pattern
    used twice in "Request Details" (bold for the requested document,
    regular weight for the reason, matching the design).
  - `presentation/additional_information_view.dart`: assembles the
    screen, reusing `DetailAppBar`, `DocumentUploadCard`, `InfoBanner`
    as-is.
- **Navigation**: `AppRoutes.additionalInformation` registered.
  `LoanDetailsController`'s `underReview` branch now checks the active
  request's tracking stage and routes to Additional Information
  instead of Track Your Request when it's
  `additionalInformationRequired`. On submit, the screen hands off to
  Track Your Request (`Get.offNamed`) — the design has no dedicated
  success screen for this action, and Final Result is explicitly out
  of scope. "Cancel Request" and "Back to Application Status" both
  reuse already-built destinations.

### Assumptions made

- **Reachability**: there is no admin UI in this build (explicitly
  excluded) and no design-evidenced customer-facing trigger for the
  backend flagging a request, so
  `flagAdditionalInformationRequired()` is correctly implemented and
  wired as the integration point, but nothing currently calls it —
  this screen isn't reachable via manual click-through by default,
  mirroring the exact same honest, documented pattern already used
  for Loan Details' `underReview` branch (Feature 6) and Feature 7's
  original mocked-state note. Verified instead via `flutter analyze`,
  `flutter test`, `flutter build apk --debug`, and careful line-by-line
  comparison against `div.phone (4).png`.
- **No reference number shown**: unlike every other screen in this
  flow, the Additional Information mockup doesn't display an
  Application Reference anywhere, so none was added.
- **Submit destination**: the design has no dedicated confirmation
  screen for this action; per the explicit instruction ("do NOT
  navigate directly to Final Result unless the design explicitly
  shows that behavior" + "the request should remain trackable from
  the Track Request screen"), a successful submit returns to Track
  Your Request.

### Verification

- `flutter analyze` — no issues found.
- `flutter test` — existing suite still passes unchanged.
- `flutter build apk --debug` — succeeded.

### Self-review

- Matches design: alert card, request details card (bold vs. regular
  text weight), upload section, info banner, submit/cancel buttons,
  and the plain-text "Back to Application Status" link all verified
  against `div.phone (4).png`.
- Previously completed features touched, all explicitly justified:
  `DocumentUploadCard` and `CancelRequestSheet` generalized
  (backward-compatible, no behavior change for existing callers);
  `TrackRequestController` updated only to use the generalized sheet
  API; `LoanDetailsController` gained the conditional-routing branch
  this feature's own trigger required. Request Restructure's
  `pickSalaryStatement()` was deliberately left untouched.
- No duplicated widgets: `ActionRequiredCard`/`LabeledTextBlock` are
  new; everything else is reused, not copied.
- Project compiles: `flutter analyze` clean, `flutter test` passing,
  debug APK build verified successful end-to-end.
- No unnecessary code: the unreachable-by-default flag path is a
  documented judgment call consistent with established project
  precedent, not an oversight.

### Next steps

Completed — superseded by Feature 3.5.

## Feature 3.5: Required Authorizations — Completed (2026-07-24)

Built the consent screen matching `design/div.phone.png` ("Loan
Restructuring") exactly. Inserted retroactively into the flow between
Loan Details and Request Restructure — "Restructure Loan" now leads
here first.

### What was built

- **`lib/features/required_authorizations/`** — deliberately has no
  `models/services/repositories`, unlike every other feature: there is
  no data to fetch and the instructions explicitly forbid calling any
  service or touching backend state, so a service layer would have
  been empty ceremony.
  - `controllers/required_authorizations_controller.dart`: two
    `RxBool`s (Credit Report, Social Security). `isFormValid` requires
    only Credit Report Authorization — Social Security stays optional,
    exactly as specified. `onContinuePressed()` just navigates to the
    already-existing Request Restructure screen; no state mutation,
    no repository call.
  - `widgets/authorization_card.dart`: the checkbox + title +
    description row, reused for both authorizations.
  - `presentation/required_authorizations_view.dart`: header
    illustration (document icon + navy checkmark badge, built as a
    proper `Stack` composite this time — see Assumptions), heading,
    description, "Required Authorizations" title, both cards, the
    reused `InfoBanner`, and the disabled-until-valid Continue button.
- **Navigation**: `AppRoutes.requiredAuthorizations` registered.
  `LoanDetailsController`'s `eligibleForRestructuring` branch now
  routes here instead of directly to Request Restructure — the one
  explicitly-required change to a previously completed feature, per
  this feature's own stated trigger.
- **Reused as-is**: `DetailAppBar`, `InfoBanner`. `Checkbox` is styled
  inline (rounded square, themed border/active colors) rather than as
  a new core theme addition, since this is its only use so far.

### Assumptions made

- **Illustration fidelity**: earlier screens (Submission Confirmation,
  Request Cancelled) approximated this same document-icon illustration
  with a single plain icon, documented at the time as a simplification
  since no icon assets were provided. This screen explicitly lists
  "Illustration" as a required element, so it gets the fuller
  treatment here (document icon + small navy checkmark-badge circle,
  composited via `Stack`) — still a Material-icon approximation, not
  the exact custom artwork, but closer to the design than the earlier
  simplification. The earlier screens were **not** retrofitted to
  match, per "never modify a previously completed feature unless
  instructed."

### Verification

- `flutter analyze` — no issues found.
- `flutter test` — existing suite still passes unchanged.
- `flutter build apk --debug` — succeeded.

### Self-review

- Matches design: header, illustration, heading, description, both
  authorization cards, info banner, and disabled/enabled Continue
  button verified against `div.phone.png`.
- No previously completed feature was modified except the single
  explicitly-required change: Loan Details' eligible-for-restructuring
  branch now points here instead of Request Restructure directly.
- No duplicated widgets: `AuthorizationCard` is new; `DetailAppBar`
  and `InfoBanner` reused unchanged.
- Project compiles: `flutter analyze` clean, `flutter test` passing,
  debug APK build verified successful end-to-end.
- No unnecessary code: no service/repository/model layer was added
  precisely because this screen has nothing to fetch or persist —
  omitting it here is intentional, not an inconsistency with the
  established architecture.

### Next steps

Completed — note: `AuthorizationCard` was generalized and promoted to
`core/widgets/checkbox_card.dart` during Feature 9 (reused a second
time there); this section's earlier "new widget" line is now
historical.

## Feature 9: Final Result — Completed (2026-07-24)

Built the Final Result screen matching both decision outcomes shown in
the Design folder: `design/div.phone (5).png` ("Loan Restructuring
Approved") and `design/div.phone (7).png` ("Request Not Approved").

### What was built

- **One more widget generalized and promoted to `core/widgets/`**,
  same pattern as Feature 8: `AuthorizationCard` (from
  `required_authorizations/widgets/`) became `CheckboxCard` — `title`
  is now optional, since the Approved screen's checkbox has a single
  paragraph with no separate bold title, unlike Required
  Authorizations' two cards. Required Authorizations' own usage is
  unchanged (backward-compatible).
- **Result feature** (`lib/features/result/`) — built exactly as
  instructed: `ResultController`, `ResultRepository`, `ResultService`.
  - `models/`: `ResultStatus` (`approved`/`rejected` — the only two
    evidenced), `ApprovedLoanTerms`, `RejectionDetails`, and
    `ResultModel` (a discriminated union: exactly one of
    `approvedTerms`/`rejectionDetails` is set, matching `status`) —
    modeling the future API response shape directly.
  - `services/result_service.dart`: **the simple, temporary,
    self-contained mock instructed** — unlike every other mocked
    service in this app, it does **not** read or write
    `MockedApplicationState`. No new mocked workflow, fake admin
    action, or shared state was introduced, per this feature's
    explicit constraint.
  - `repositories/result_repository.dart`: thin pass-through, same
    established pattern.
  - `controllers/result_controller.dart`: loads the result; exposes
    the Approved screen's agreement checkbox + disabled-until-checked
    "Accept New Terms" (no-op — see Assumptions); reuses the
    **existing** `CancelRequestSheet`/`CancelRequestRepository` for
    "Cancel Request" exactly as done in Track Request/Additional
    Information — no new cancel logic.
  - `widgets/detail_row.dart`: a label/value row for the two decision
    summary cards. Kept feature-local rather than extending `core`'s
    `KeyValueRow`, because the Rejected screen's "Reason" field wraps
    a long paragraph — reusing `KeyValueRow` as-is would have caused
    a `RenderFlex` overflow, and widening its contract for one new
    caller felt riskier than a small local variant.
  - `presentation/result_view.dart`: **one route/controller, two
    structurally different layouts** — the Approved screen has a
    `DetailAppBar` (back button + title, since it's still an
    actionable "decide now" screen) while the Rejected screen has a
    `BrandMark` header and no back button (a genuine terminal state,
    matching Request Cancelled's chrome). Both share the same
    `_StatusIcon` composite (document icon + colored badge, green
    check for Approved, muted clock outline for Rejected).
- **Navigation**: `AppRoutes.result` registered. Rejected's "Back to
  Home"/"View Loan Details" and Approved's "Cancel Request" all reuse
  already-built screens/flows, per instructions. Approved's "Accept
  New Terms" is a documented no-op (see Assumptions).

### Assumptions made

- **Scope boundary — Approved vs. Agreement Accepted**: the design
  also has an "Agreement Accepted" screen and a "Confirm Acceptance"
  modal, reachable from the Approved screen's "Accept New Terms"
  button. These represent the *customer's subsequent response* to an
  approval, not "the final outcome... after the bank has completed
  its review" (this feature's own framing) — and the prompt's
  examples were only "Approved, Rejected." Building them would have
  meant inventing a third UI-state pathway beyond what was asked, so
  "Accept New Terms" is wired to a documented no-op, mirroring the
  established pattern for every other out-of-scope destination in
  this project (e.g. Loan Details' `underReview` branch in Feature 6).
- **Reachability**: consistent with Feature 8's Additional Information
  screen and for the same reason (no admin tool, no time-based
  simulation, and this feature explicitly forbids adding either) —
  this screen is fully and correctly built but not wired to a
  click-through trigger from elsewhere in the app. `ResultService`
  mocks `approved` by default; `rejected` is fully implemented and
  verified by code review against `div.phone (7).png` but not
  currently exercisable via manual navigation.
- **Decision summary row overflow fix**: `DetailRow` right-aligns all
  values including the wrapped rejection reason, matching the other
  rows in the same card for visual consistency, even though the
  design's own reason text appears left-aligned — a minor, deliberate
  trade-off favoring consistency within the card over exact alignment
  fidelity for that one field.

### Verification

- `flutter analyze` — no issues found.
- `flutter test` — existing suite still passes unchanged.
- `flutter build apk --debug` — succeeded.

### Self-review

- Matches design: both layouts (icon, badge, heading, description,
  decision summary card, info banner, buttons, helper text) verified
  against `div.phone (5).png` and `div.phone (7).png`.
- No previously completed feature was modified — `CheckboxCard`'s
  generalization is additive/backward-compatible, and Required
  Authorizations' own screen is visually and behaviorally unchanged.
- No duplicated widgets: `DetailRow` is new and intentionally
  feature-local (see above); `CheckboxCard`, `StatusBadge`,
  `BrandMark`, `DetailAppBar`, `InfoBanner` all reused, not copied.
  `CancelRequestSheet`/`CancelRequestRepository` reused unchanged —
  no parallel cancel flow invented.
- Project compiles: `flutter analyze` clean, `flutter test` passing,
  debug APK build verified successful end-to-end.
- No unnecessary code: `ResultService` intentionally omits any
  `MockedApplicationState` dependency, per instructions — this is a
  deliberate scope boundary, not an inconsistency with how every
  other feature's service is wired.

### Next steps

Waiting for the next feature prompt.
