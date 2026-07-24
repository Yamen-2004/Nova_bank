# Backend Requirements

This document tracks what the backend will eventually need to support,
based on what the frontend has implemented so far. It is updated at
the end of every feature. No networking, authentication, or real API
integration has been implemented yet — the app currently uses mocked
data only.

## Feature 1: Application Foundation

No screens or data-driven features were built in this feature, so
there are no concrete API requirements yet.

- `dio` has been added as a dependency for future HTTP integration,
  but no `Dio` instance, base URL, interceptors, or API client has
  been configured. This will be set up in `lib/core/network/` (or
  equivalent) once the first feature that actually needs data is
  built.
- Per current instructions, all future features will use mocked
  repositories/services first; each mock will note here what real
  endpoint/contract it stands in for.

## Anticipated domains (from Design folder review only — not yet built)

The Design folder shows a loan restructuring flow. These are
observations for future planning only, not commitments to build:

- Home dashboard: account summary (total/available balance, monthly
  spending), linked accounts list.
- Loans: list of loans with status, loan detail (amount, interest
  rate, monthly payment, term, dates), restructuring eligibility.
- Loan restructuring request: submission (type, description, document
  uploads), review/confirmation, application status tracking with
  timeline, approval/rejection/cancellation outcomes, additional
  document requests.

Detailed field-level requirements will be documented per feature as
each screen is actually implemented.

## Feature 2: Initial User Flow

### `GET /home/dashboard`

Backs the Home screen (`lib/features/home/services/home_service.dart`,
currently mocked in `HomeService.fetchDashboard`).

**Request parameters**: none beyond the authenticated session/user
context (auth is out of scope for this demo).

**Expected response body**:

```json
{
  "customerName": "Naser",
  "greeting": "Good Morning",
  "dateLabel": "Tuesday, July 21",
  "totalBalance": 23450.75,
  "availableBalance": 18900.00,
  "monthlySpending": 4550.00,
  "currency": "JOD",
  "accounts": [
    {
      "id": "acc-current-4589",
      "name": "Current Account",
      "maskedNumber": "•••• 4589",
      "balance": 12400.00,
      "currency": "JOD",
      "type": "current"
    }
  ]
}
```

**Required fields**: `customerName`, `totalBalance`, `availableBalance`,
`monthlySpending`, `currency`, `accounts` (each with `id`, `name`,
`maskedNumber`, `balance`, `currency`, `type`).

**Notes for backend**:
- `type` should be an enum (`current` | `savings`, extendable) — the
  frontend maps it to icon/color, not label text.
- No pagination assumed for `accounts`; the mock only has 2. Confirm
  whether a real customer's account list needs pagination.
- `greeting`/`dateLabel` are currently static mock text; decide
  whether these are server-computed (e.g. server-side time-of-day
  greeting) or client-computed from a raw timestamp.

## Feature 3: Loan Details

### Endpoint

`GET /loans/details/{id}`

Backs the Loan Details screen
(`lib/features/loan_details/services/loan_details_service.dart`,
currently mocked in `LoanDetailsService.fetchLoanDetails`).

### Request Parameters

| Name | Location | Type   | Required | Description                          |
|------|----------|--------|----------|---------------------------------------|
| `id` | path     | string | yes      | Unique loan identifier (e.g. `loan-home-001`) |

No query parameters. No request body (GET).

### Expected Response

```json
{
  "id": "loan-home-001",
  "name": "Home Loan",
  "status": "eligible_for_restructuring",
  "remainingBalance": 15000.00,
  "originalLoanAmount": 20000.00,
  "interestRate": 5.25,
  "monthlyPayment": 420.00,
  "remainingTermMonths": 48,
  "nextPaymentDate": "2026-08-25",
  "loanStartDate": "2023-01-12",
  "currency": "JOD"
}
```

### Required Fields

`id`, `name`, `status`, `remainingBalance`, `originalLoanAmount`,
`interestRate`, `monthlyPayment`, `remainingTermMonths`,
`nextPaymentDate`, `loanStartDate`, `currency`. All fields are
required in the response — the screen has no optional/empty states
for any of them.

### Validation Rules

- `id` must reference a loan owned by the authenticated customer.
- `status` must be one of the values the frontend currently renders:
  `eligible_for_restructuring`, `under_review` (see Notes — more
  values likely exist elsewhere, e.g. "Restructuring in Progress" was
  seen on the My Loans list mockup, but only these two appear on this
  screen so only these two are documented here).
- `remainingBalance`, `originalLoanAmount`, `monthlyPayment` should be
  non-negative decimals with 2 decimal places.
- `interestRate` is a percentage (e.g. `5.25` = 5.25%), non-negative.
- `remainingTermMonths` is a non-negative integer.
- `nextPaymentDate` / `loanStartDate` are ISO 8601 dates;
  `loanStartDate` should be chronologically before `nextPaymentDate`.

### Possible Error Responses

| Status | Meaning                                      |
|--------|-----------------------------------------------|
| 401    | Not authenticated.                             |
| 403    | Authenticated but loan does not belong to the requesting customer. |
| 404    | No loan exists with the given `id`.            |
| 500    | Unexpected server error.                       |

### Authentication Requirements

Requires an authenticated session (bearer token / session cookie —
exact mechanism not yet defined, since auth is explicitly out of
scope for this demo build). The endpoint must scope results to the
authenticated customer; `id` alone must not be sufficient to read
another customer's loan.

### Notes for backend

- `status` drives which primary button label and helper text the
  frontend shows ("Restructure Loan" vs "Track Restructuring" +
  review-in-progress message). If more statuses exist (e.g. approved,
  rejected, cancelled — seen on other mockups outside this feature's
  scope), the frontend will need those values added and mapped in a
  future feature; do not assume this list is exhaustive.

## Feature 4: Request Restructure

### Endpoint

`POST /requestRestructure`

Backs the Request Restructure screen's "Continue" action
(`lib/features/request_restructure/services/request_restructure_service.dart`,
currently mocked in `RequestRestructureService.submit`).

### Method

`POST`

### Request Body

```json
{
  "restructuringType": "Easy Pay",
  "reasonOfRestructure": "I recently experienced a reduction in my monthly income and would like to reduce my monthly payment until my financial situation improves."
}
```

**IMPORTANT — UI-only fields, not sent to backend:**

The Request Restructure screen also collects an "Additional Supporting
Documents" file (optional) and a "Salary Statement" file (required in
the UI). **Both are strictly for demonstrating the upload UX in this
build.** They are held only in local app state
(`RequestRestructureController.supportingDocument` /
`.salaryStatement`, as `PlatformFile` from the device file picker),
are never read into memory for transmission, and are **not** included
in this request body. The backend for this project does not receive
these files. When real document upload is implemented in a future
feature, it will very likely be a separate multipart endpoint (or
pre-signed upload), not a field on this JSON body — do not assume it
will simply be added here.

### Validation Rules

- `restructuringType` — required; must be one of the backend's
  supported restructuring type codes. Only `"Easy Pay"` is evidenced
  in the design (shown as the selected type on the Review Request
  screen); the frontend currently offers only this single option, but
  the backend enum is very likely larger — confirm the full list.
- `reasonOfRestructure` — required, non-empty, trimmed. No max length
  is shown in the design; the frontend does not currently enforce one.
- Loan referenced by the request (implicit — see Notes) must belong to
  the authenticated customer and must be in a status that allows
  restructuring (i.e. equivalent to `eligible_for_restructuring` on
  `GET /loans/details/{id}`).

### Business Rules

- A loan that is already `under_review` (or otherwise not eligible)
  must not be able to submit a second restructuring request — the
  frontend already only exposes this action from the
  "Eligible for Restructuring" state of Loan Details.
- Submitting should transition the loan's status to `under_review` and
  produce a trackable application reference (see Expected Response),
  matching the "Application Status" / "Review Information" mockups
  elsewhere in the design (out of scope to build, but informs this
  contract).

### Expected Response

```json
{
  "requestId": "LR-2026-004582",
  "status": "submitted",
  "submittedAt": "2026-07-24T14:35:00Z",
  "estimatedReviewTime": "3-5 Business Days",
  "nextStepMessage": "Our loan specialists will review your request and notify you if additional information is required."
}
```

**Updated by Feature 5 (Submission Confirmation):** `estimatedReviewTime`
and `nextStepMessage` were added — the Submission Confirmation screen
displays both directly (`SubmissionConfirmationView`'s "Review
Information" card), and they're the only two pieces of that screen's
content not already covered by `requestId`/`status`/`submittedAt`.
No new endpoint was introduced; this is an extension of the same
`POST /requestRestructure` response documented in Feature 4.

Also corrected: `status` is `"submitted"` immediately after this call,
not `"under_review"` — that transition happens later, once a
specialist actually begins reviewing (see the "Application Status"
screen's timeline in the design, out of scope to build). This is the
*application's* status, distinct from the *loan's* status returned by
`GET /loans/details/{id}` (`eligible_for_restructuring` /
`under_review`), which only changes once the application enters
review.

### Required Fields

Request: `restructuringType`, `reasonOfRestructure`. Response:
`requestId`, `status`, `submittedAt`, `estimatedReviewTime`,
`nextStepMessage`.

### Possible Error Responses

| Status | Meaning                                                        |
|--------|-----------------------------------------------------------------|
| 400    | Missing/invalid `restructuringType` or empty `reasonOfRestructure`. |
| 401    | Not authenticated.                                             |
| 403    | Loan does not belong to the requesting customer.                |
| 409    | Loan is not currently eligible for restructuring (e.g. already under review). |
| 500    | Unexpected server error.                                       |

### Authentication Requirements

Requires an authenticated session, same as `GET /loans/details/{id}`
(exact mechanism not yet defined — auth is out of scope for this demo
build). The backend must independently re-verify eligibility
server-side; the frontend's disabled/enabled button state is a UX
convenience only, not a security control.

### Notes for backend

- The frontend does not currently know which loan the request applies
  to in a structured way (no loan-selection UI has been built yet — see
  Feature 3's notes on the `Loans` tab wiring). When a real
  multi-loan flow exists, this endpoint will need a `loanId` in the
  request body or path; that field is intentionally not included yet
  since it isn't shown anywhere in the current design and would be
  invented.

## Feature 5: Submission Confirmation

No new backend endpoint. This feature only renders the result already
returned by `POST /requestRestructure` (see the updated Expected
Response above) — passed in-memory from
`RequestRestructureController` to `SubmissionConfirmationController`
via GetX navigation arguments. The "copy reference number" action is
a local clipboard operation (`Clipboard.setData`) and never touches
the network.

## Feature 6: Track Your Request

### Endpoint

`GET /trackRestructureRequest`

Backs the Application Status / Track Your Request screen
(`lib/features/track_request/services/track_request_service.dart`,
currently mocked in `TrackRequestService.fetchTrackingStatus`).

### Request Parameters

| Name        | Location | Type   | Required | Description                                    |
|-------------|----------|--------|----------|--------------------------------------------------|
| `requestId` | query    | string | yes      | The application reference to track (e.g. `LR-2026-004582`), the same identifier returned by `POST /requestRestructure`. |

No request body (GET).

### Expected Response

```json
{
  "loanName": "Home Loan",
  "applicationStatus": "under_review",
  "applicationReference": "LR-2026-004582",
  "submittedDate": "2026-07-22",
  "estimatedCompletion": "3-5 Business Days",
  "timeline": [
    {
      "title": "Request Submitted",
      "status": "completed",
      "date": "2026-07-22"
    },
    {
      "title": "Under Review",
      "status": "current",
      "description": "Your restructuring request is currently being reviewed by our loan specialists."
    },
    {
      "title": "Decision Pending",
      "status": "upcoming",
      "description": "We'll notify you once a final decision has been made."
    }
  ],
  "latestUpdate": {
    "message": "Your application is currently under review. No action is required from you at this time.",
    "lastUpdatedAt": "2026-07-24T14:35:00Z"
  },
  "whatsNext": [
    "Our team reviews your submitted information.",
    "Additional documents may be requested if needed.",
    "You'll receive a notification once a decision has been made."
  ]
}
```

**Required fields**: `loanName`, `applicationStatus`,
`applicationReference`, `submittedDate`, `estimatedCompletion`,
`timeline` (each item: `title`, `status`, and either `date` or
`description`), `latestUpdate` (`message`, `lastUpdatedAt`),
`whatsNext`. Only the fields shown on this screen are included — no
extra fields were invented.

### Status Values

- `applicationStatus` (top badge): only `"under_review"` is evidenced
  on this screen. Other application-level statuses almost certainly
  exist (e.g. approved/rejected/cancelled — seen on other out-of-scope
  mockups) but are not documented here since this screen doesn't
  render them; do not assume this list is exhaustive.
- `timeline[].status`: exactly three values are evidenced —
  `"completed"`, `"current"`, `"upcoming"` — matching the three
  timeline steps shown (Request Submitted / Under Review / Decision
  Pending). The frontend does not support any other step count or
  status value; adding either requires a frontend change, not just a
  backend one.

### Possible Error Responses

| Status | Meaning                                                        |
|--------|-----------------------------------------------------------------|
| 401    | Not authenticated.                                             |
| 403    | `requestId` does not belong to the requesting customer.         |
| 404    | No application exists with the given `requestId`.               |
| 500    | Unexpected server error.                                       |

### Authentication Requirements

Requires an authenticated session, same as the other documented
endpoints (exact mechanism not yet defined — auth is out of scope for
this demo build). The backend must scope results to the authenticated
customer; `requestId` alone must not be sufficient to read another
customer's application.

### Notes for backend

- The frontend currently hardcodes the tracked `requestId`
  (`LR-2026-004582`, matching Feature 4/5's mocked data) since no
  request-selection UI exists yet. This is the same application
  throughout the mocked flow: submitted in Feature 4, confirmed in
  Feature 5, tracked here.
- "Cancel Request" is now wired (see Feature 7 below) via its own
  `POST /cancelRestructure` endpoint, not part of this `GET`.

## Feature 7: Cancel Request

### Endpoint

`POST /cancelRestructure`

Backs the "Yes, Cancel Request" confirmation on the Track Your Request
screen
(`lib/features/cancel_request/services/cancel_request_service.dart`,
currently mocked in `CancelRequestService.cancel`).

### Method

`POST`

### Request Body

```json
{
  "requestId": "LR-2026-004582"
}
```

No other fields — nothing else is collected in the confirmation
sheet shown in the design (just a warning message and two buttons).

### Business Rules

- Only requests currently in a cancellable state (i.e. `submitted` or
  `under_review`, per `GET /trackRestructureRequest`'s
  `applicationStatus`) may be cancelled. A request that has already
  reached a final state (approved/rejected/cancelled — out of scope
  to build, but implied by other mockups) must be rejected.
- Cancelling a request must **not** modify the underlying loan
  itself — per the design's own copy ("Your existing loan agreement
  remains unchanged"), the loan simply becomes eligible for a new
  restructuring request again (equivalent to
  `eligible_for_restructuring` on `GET /loans/details/{id}`).
- This action is irreversible (matches the confirmation sheet's "This
  action cannot be undone" warning) — there is no "un-cancel".

### Expected Response

```json
{
  "applicationReference": "LR-2026-004582",
  "status": "cancelled",
  "cancellationDate": "2026-07-22"
}
```

**Required fields**: `applicationReference`, `status`,
`cancellationDate` — the three values shown on the "Request Cancelled"
screen's "Application Details" card. No other fields are collected or
displayed by this screen, so no others are documented here.

### Possible Error Responses

| Status | Meaning                                                        |
|--------|-----------------------------------------------------------------|
| 401    | Not authenticated.                                             |
| 403    | `requestId` does not belong to the requesting customer.         |
| 404    | No application exists with the given `requestId`.               |
| 409    | Application is not in a cancellable state (already decided or already cancelled). |
| 500    | Unexpected server error.                                       |

### Authentication Requirements

Requires an authenticated session, same as the other documented
endpoints (exact mechanism not yet defined — auth is out of scope for
this demo build). The backend must independently re-verify the
request belongs to the authenticated customer and is still
cancellable; the frontend showing the "Cancel Request" button is a UX
convenience only, not a security control.

### Notes for backend / mocked-state scope

This build's mocked data is intentionally not stateful across
screens — every screen fetches its own fresh mock on load (no shared
in-memory store), consistent with every prior feature. Cancelling
here does not retroactively change what `LoanDetailsService` or
`TrackRequestService` return elsewhere in this build; introducing
cross-screen mocked state was judged out of proportion for a demo
whose backend doesn't exist yet, especially since the loan's mocked
status is already `eligible_for_restructuring` — the same value it
would need to revert to after a cancellation, per the Business Rules
above. A real backend integration would naturally make this
consistent everywhere via `GET /loans/details/{id}` and
`GET /trackRestructureRequest` reflecting the true, current state.

> **Superseded:** a later architecture refactor (see PROJECT_PROGRESS.md)
> introduced exactly this shared in-memory state
> (`MockedApplicationState`), since a subsequent feature needed Loan
> Details to reflect Under Review after a real submission — something
> independent per-screen mocks couldn't do. `CancelRequestService`
> now calls `MockedApplicationState.recordCancellation()`. The
> endpoint contract documented above is unchanged.

## Feature 8: Additional Information

### Endpoint

`POST /additionalInformation`

Backs the Additional Information screen's "Submit Document" action
(`lib/features/additional_information/services/additional_information_service.dart`,
currently mocked in `AdditionalInformationService.submit`).

### Method

`POST`

### Request Body

```json
{
  "requestId": "LR-2026-004582"
}
```

**IMPORTANT — the uploaded document is UI-only, not sent to backend:**
matching the same rule established for Request Restructure's Salary
Statement (Feature 4), the document picked on this screen
(`AdditionalInformationController.selectedDocument`, a `PlatformFile`
from the device file picker) demonstrates the upload UX only. It is
held in local app state, never read into memory for transmission, and
is **not** included in this request body. When real document upload
is implemented, it will very likely be a separate multipart endpoint,
not a field on this JSON body.

### Validation Rules

- `requestId` — required; must reference a request currently in the
  `additional_information_required` state (see Status Values on
  `GET /trackRestructureRequest`, extended below).
- A document must have been attached before this endpoint is called —
  enforced client-side today (the "Submit Document" button is disabled
  until a file is picked); the backend should still reject a request
  with no attachment recorded, in case a real upload step precedes
  this call.

### Business Rules

- Only requests in `additional_information_required` may call this
  endpoint — calling it for a request that's `submitted`,
  `under_review`, or already resolved must be rejected.
- On success, the request's status returns to `under_review` — this
  action answers the specialist's follow-up, it does not itself
  decide the application (no Approved/Rejected transition happens
  here).

### Expected Response

```json
{
  "requestId": "LR-2026-004582",
  "status": "under_review"
}
```

**Required fields**: request: `requestId`. Response: `requestId`,
`status`. No other fields are collected or displayed by this screen's
own action, so no others are documented here.

### Possible Error Responses

| Status | Meaning                                                        |
|--------|-----------------------------------------------------------------|
| 401    | Not authenticated.                                             |
| 403    | `requestId` does not belong to the requesting customer.         |
| 404    | No application exists with the given `requestId`.               |
| 409    | Application is not currently awaiting additional information.   |
| 500    | Unexpected server error.                                       |

### Authentication Requirements

Requires an authenticated session, same as the other documented
endpoints (exact mechanism not yet defined — auth is out of scope for
this demo build). The backend must independently re-verify the
request belongs to the authenticated customer and is actually awaiting
information; the frontend's enabled/disabled button state is a UX
convenience only, not a security control.

### Related addition to `GET /trackRestructureRequest`'s Status Values

This feature adds a new reachable `applicationStatus` /
`timeline[].status` value not previously documented: **
`additional_information_required`**. The frontend's shared mocked
state (`RequestTrackingStage.additionalInformationRequired`) models
this; a real backend should ensure this value is included in that
endpoint's status enum, since it drives which screen (Track Your
Request vs. Additional Information) the customer is routed to when
checking on their application (see `LoanDetailsController`'s routing
logic).

### Notes for backend / demo reachability

There is no admin tool in this build (explicitly out of scope) to
flag a request as needing more information, so
`MockedApplicationState.flagAdditionalInformationRequired()` exists as
the designated integration point but is not currently called by any
UI action — this mirrors the same "correctly wired, not yet
exercisable via manual click-through" pattern already used for Loan
Details' `underReview` branch (Feature 6) and is intentional, not an
oversight. The screen itself, its mocked data, and its submit/cancel
actions are fully implemented and reachable by directly navigating to
its route.

## Feature 9: Final Result

### Endpoint

`GET /restructureRequests/{requestId}/result`

Backs the Final Result screen (Approved / Rejected)
(`lib/features/result/services/result_service.dart`, currently mocked
in `ResultService.getResult`). Path-param style chosen to match the
existing `GET /loans/details/{id}` convention rather than the
query-param style used by `GET /trackRestructureRequest` — both exist
in this codebase today; this endpoint follows the path-param
convention since `requestId` unambiguously identifies a single
resource, matching REST practice.

### HTTP Method

`GET`

### Request Parameters

| Name        | Location | Type   | Required | Description                          |
|-------------|----------|--------|----------|---------------------------------------|
| `requestId` | path     | string | yes      | The application reference to fetch the decision for (e.g. `LR-2026-004582`). |

No query parameters. No request body (GET).

### Response Body

A discriminated union on `status` — exactly one of `approvedTerms` /
`rejection` is present, matching `status`:

**Approved:**

```json
{
  "requestId": "LR-2026-004582",
  "status": "approved",
  "decidedAt": "2026-08-01T00:00:00Z",
  "approvedTerms": {
    "monthlyPayment": 320.00,
    "interestRate": 4.80,
    "remainingTermMonths": 60,
    "effectiveDate": "2026-08-01",
    "currency": "JOD"
  }
}
```

**Rejected:**

```json
{
  "requestId": "LR-2026-004582",
  "status": "rejected",
  "decidedAt": "2026-08-01T00:00:00Z",
  "rejection": {
    "reason": "Your current financial information does not meet the eligibility requirements for loan restructuring at this time."
  }
}
```

**Required fields**: `requestId`, `status`, `decidedAt`, plus exactly
one of `approvedTerms` (all 5 sub-fields required) or `rejection`
(`reason` required) depending on `status`.

### Status Values

Exactly two values are evidenced in the design and implemented by the
frontend:

| Value      | Meaning                                                        |
|------------|-----------------------------------------------------------------|
| `approved` | Request approved; `approvedTerms` is present. Customer must review and accept (or cancel) before the new agreement takes effect — see Notes. |
| `rejected` | Request rejected; `rejection` is present.                       |

No other outcome (e.g. a partial/conditional approval) is evidenced
in the Design folder, so none is modeled — do not assume this list is
exhaustive; confirm with design before adding a third value, since the
frontend would need a corresponding screen built first.

### Error Responses

| Status | Meaning                                                        |
|--------|-----------------------------------------------------------------|
| 401    | Not authenticated.                                             |
| 403    | `requestId` does not belong to the requesting customer.         |
| 404    | No application exists with the given `requestId`.               |
| 409    | Application has not yet been decided (still `submitted` / `under_review` / `additional_information_required` — no result to return yet). |
| 500    | Unexpected server error.                                       |

### Validation Rules

- `requestId` must reference an application belonging to the
  authenticated customer.
- The application must be in a decided state (`approved` or
  `rejected`) — calling this endpoint for an application still in
  progress must return `409`, not a partial/empty result.
- `approvedTerms.interestRate` is a percentage (e.g. `4.80` = 4.80%),
  non-negative. `approvedTerms.monthlyPayment` is a non-negative
  decimal. `approvedTerms.remainingTermMonths` is a non-negative
  integer. `approvedTerms.effectiveDate` must be on or after
  `decidedAt`.
- `rejection.reason` is a non-empty, customer-readable string (no
  fixed enum — this is free text from the loan specialist, matching
  the mockup's specific, contextual wording).

### Authentication Requirements

Requires an authenticated session, same as every other documented
endpoint (exact mechanism not yet defined — auth is out of scope for
this demo build). The backend must independently verify `requestId`
belongs to the authenticated customer.

### Architecture notes

- `ResultService` is a **simple, temporary, self-contained mock** —
  unlike `LoanDetailsService`/`RequestRestructureService`/etc., it
  does **not** read or write `MockedApplicationState`. Per this
  feature's explicit instructions, no new mocked workflow, fake admin
  action, or additional shared application state was introduced.
  Swapping `ResultService` for a `ResultApiService` that calls this
  endpoint via Dio should be the only change required —
  `ResultRepository` and `ResultController` depend only on the method
  signature `Future<ResultModel> getResult(String requestId)` and
  `ResultModel`'s shape, both of which already mirror this contract.
- **Reachability**: like Feature 8's Additional Information screen,
  there is no admin tool or time-based simulation in this build to
  transition a request to `approved`/`rejected`, so this screen isn't
  wired to a click-through trigger from elsewhere in the app yet —
  it's a correctly-built, standalone, registered route
  (`AppRoutes.result`) ready for a future feature (or real backend
  polling/push) to navigate to.
- **Not part of this contract**: accepting the approved terms
  ("Accept New Terms" → "Confirm Acceptance" → "Agreement Accepted",
  seen elsewhere in the design) is a separate future feature and a
  separate future endpoint (very likely
  `POST /restructureRequests/{id}/accept`) — out of scope here.
  "Cancel Request" on the Approved screen reuses the *existing*
  `POST /cancelRestructure` contract unchanged.
