/// The stage an active restructuring request is at.
///
/// Only `underReview` and `additionalInformationRequired` are
/// reachable in this mocked build — no Approved/Rejected/Decision
/// flow has been built yet (those screens are out of scope for the
/// features implemented so far). This exists as its own type, rather
/// than inlining a bool, so adding a later stage only means adding an
/// enum value and a `MockedApplicationState` transition, not
/// restructuring how `track_request` reads the current stage.
enum RequestTrackingStage { underReview, additionalInformationRequired }
