import 'package:intl/intl.dart';

/// Returns formatted date string for an ISO datetime string.
/// Example: "2026-03-01T19:05:29.926Z"
/// - "dd MMM yyyy"           → 01 Mar 2026
/// - "dd MMM yyyy, HH:mm"    → 01 Mar 2026, 19:05
/// - "dd MMM yyyy, hh:mm a"  → 01 Mar 2026, 07:05 PM
/// - "dd MMM yyyy, HH:mm:ss" → 01 Mar 2026, 19:05:29
String formatDate(String isoDate, {String format = 'dd MMM yyyy'}) {
  try {
    final parsed = DateTime.parse(isoDate);
    final formatter = DateFormat(format);
    return formatter.format(parsed);
  } catch (e) {
    return isoDate; // fallback: return unformatted if parse fails
  }
}