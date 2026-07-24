/// Formats dates as shown across the design (loan dates, application
/// dates): [formatLong] for "25 August 2026", [formatShort] for the
/// abbreviated "25 Aug 2026" style used on the Track Request timeline.
abstract class DateFormatter {
  DateFormatter._();

  static const List<String> _months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December',
  ];

  static String formatLong(DateTime date) {
    return '${date.day} ${_months[date.month - 1]} ${date.year}';
  }

  static String formatShort(DateTime date) {
    final month = _months[date.month - 1];
    return '${date.day} ${month.substring(0, 3)} ${date.year}';
  }
}
