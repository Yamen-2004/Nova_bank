/// The three states a timeline step can be in, exactly as shown on the
/// Application Timeline (Request Submitted / Under Review / Decision
/// Pending). No other states are evidenced in the design.
enum TimelineStepStatus { completed, current, upcoming }

class TimelineStep {
  const TimelineStep({
    required this.title,
    required this.status,
    required this.badgeLabel,
    this.subtitle,
  });

  final String title;
  final TimelineStepStatus status;
  final String badgeLabel;

  /// Either a completed date ("22 Jul 2026") or a description
  /// ("Your restructuring request is currently being reviewed...").
  /// Rendered identically in the design either way.
  final String? subtitle;
}
