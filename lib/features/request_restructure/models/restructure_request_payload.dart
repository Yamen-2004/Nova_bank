/// The exact backend request body for `POST /requestRestructure`.
///
/// Intentionally holds only [restructuringType] and [reasonOfRestructure]
/// — the selected Supporting Document / Salary Statement files are
/// UI-only, kept in local app state, and must never be included here.
/// See BACKEND_REQUIREMENTS.md.
class RestructureRequestPayload {
  const RestructureRequestPayload({
    required this.restructuringType,
    required this.reasonOfRestructure,
  });

  final String restructuringType;
  final String reasonOfRestructure;
}
