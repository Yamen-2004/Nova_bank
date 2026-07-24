/// The loan status states shown on the Loan Details screen in the
/// design. Only these two states are represented — no other status
/// values appear on this screen.
///
/// Lives in `core/state` (not a single feature) because it's part of
/// the shared mocked application state: both `loan_details` and the
/// restructuring flow (`request_restructure`, `track_request`,
/// `cancel_request`) need to read and react to it.
enum LoanStatus { eligibleForRestructuring, underReview }
