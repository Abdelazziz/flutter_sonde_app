class AppDateUtils {
  /// Returns a [DateTime] object with only year, month, and day (time set to 00:00).
  static DateTime dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  /// Returns the difference in full days between two dates (ignoring time).
  static int daysBetween(DateTime from, DateTime to) {
    final start = dateOnly(from);
    final end = dateOnly(to);
    return end.difference(start).inDays;
  }

  /// Checks if two dates fall on the same day (ignoring time).
  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  /// Returns true if [date] is before today.
  static bool isPast(DateTime date) {
    final today = dateOnly(DateTime.now());
    return dateOnly(date).isBefore(today);
  }

  /// Returns true if [date] is today.
  static bool isToday(DateTime date) => isSameDay(date, DateTime.now());

  /// Returns true if [date] is in the future.
  static bool isFuture(DateTime date) {
    final today = dateOnly(DateTime.now());
    return dateOnly(date).isAfter(today);
  }

  /// Returns the day of a give Date.
  static int getDay(DateTime date) => date.day;

  /// Returns the month of a give Date.
  static int getMonth(DateTime date) => date.month;

  /// Returns the year of a give Date.
  static int getYear(DateTime date) => date.year;
}
