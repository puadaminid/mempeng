/// Prefilled "add event" link for Google Calendar. Mempeng has no account
/// or server, so it never writes to the calendar itself: the link opens
/// Google Calendar with the event filled in and the user presses Save.
/// Google then reminds with the calendar's default notification.
library;

String _two(int n) => n.toString().padLeft(2, '0');

String _date(DateTime d) => '${d.year}${_two(d.month)}${_two(d.day)}';

String _dateTime(DateTime d) =>
    '${_date(d)}T${_two(d.hour)}${_two(d.minute)}00';

/// [at] is local time. Without [hasTime] the event is all-day on that date;
/// with a time it lasts 30 minutes.
Uri googleCalendarLink({
  required String title,
  String? details,
  required DateTime at,
  required bool hasTime,
}) {
  final String dates;
  if (hasTime) {
    final end = at.add(const Duration(minutes: 30));
    dates = '${_dateTime(at)}/${_dateTime(end)}';
  } else {
    final day = DateTime(at.year, at.month, at.day);
    dates =
        '${_date(day)}/${_date(DateTime(day.year, day.month, day.day + 1))}';
  }
  return Uri.https('calendar.google.com', '/calendar/render', {
    'action': 'TEMPLATE',
    'text': title,
    'dates': dates,
    if (details != null && details.trim().isNotEmpty) 'details': details,
  });
}
