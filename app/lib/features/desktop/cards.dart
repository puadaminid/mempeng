import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../data/db.dart';
import '../../domain/calendar_month.dart';
import '../../state/providers.dart';
import '../notes/note_tile.dart' show showNoteEditor;

/// Digital clock: large hours and minutes, the date beneath.
class ClockCard extends StatefulWidget {
  const ClockCard({super.key});

  @override
  State<ClockCard> createState() => _ClockCardState();
}

class _ClockCardState extends State<ClockCard> {
  late Timer _t;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _t.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: FittedBox(
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: DateFormat('HH:mm').format(_now)),
                    TextSpan(
                      text: DateFormat(' ss').format(_now),
                      style: const TextStyle(
                        fontSize: 28,
                        color: MpColors.muted,
                      ),
                    ),
                  ],
                ),
                style: const TextStyle(
                  fontSize: 72,
                  fontWeight: FontWeight.w300,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
            ),
          ),
          Text(
            DateFormat('EEEE, d MMMM y', 'id').format(_now),
            style: t.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

/// Built-in calendar: one month on top, and below it the agenda of today
/// or the tapped date. The agenda is the notes in "Dijadwalkan" that carry
/// that date, so it always matches the inbox (one table, no copy).
class CalendarCard extends ConsumerStatefulWidget {
  const CalendarCard({super.key});

  @override
  ConsumerState<CalendarCard> createState() => _CalendarCardState();
}

class _CalendarCardState extends ConsumerState<CalendarCard> {
  late DateTime _month;
  late DateTime _selected;

  @override
  void initState() {
    super.initState();
    _goToday();
  }

  void _goToday() {
    final now = dateOnly(ref.read(clockProvider)());
    _month = DateTime(now.year, now.month);
    _selected = now;
  }

  void _shiftMonth(int by) =>
      setState(() => _month = DateTime(_month.year, _month.month + by));

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final c = MpColors.of(context);
    // Rebuilds when the day changes, so "today" moves at midnight.
    ref.watch(todayProvider);
    final today = dateOnly(ref.read(clockProvider)());
    final notes = ref.watch(scheduledProvider).value ?? const <Task>[];
    final byDay = groupByDay(notes, (n) => n.scheduledAt);
    final days = monthGrid(_month);
    final agenda = byDay[_selected] ?? const <Task>[];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => setState(_goToday),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Text(
                      DateFormat('MMMM y', 'id').format(_month),
                      style: t.titleMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ),
              IconButton(
                tooltip: l.calendarPrev,
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.chevron_left, size: 20),
                onPressed: () => _shiftMonth(-1),
              ),
              IconButton(
                tooltip: l.calendarNext,
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.chevron_right, size: 20),
                onPressed: () => _shiftMonth(1),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              for (final d in days.take(7))
                Expanded(
                  child: Text(
                    DateFormat('E', 'id').format(d),
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 11, color: MpColors.muted),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          for (var w = 0; w < days.length; w += 7)
            Row(
              children: [
                for (final d in days.skip(w).take(7))
                  Expanded(
                    child: _DayCell(
                      day: d,
                      inMonth: d.month == _month.month,
                      isToday: d == today,
                      selected: d == _selected,
                      notes: byDay[d] ?? const [],
                      onTap: () => setState(() {
                        _selected = d;
                        if (d.month != _month.month) {
                          _month = DateTime(d.year, d.month);
                        }
                      }),
                    ),
                  ),
              ],
            ),
          const SizedBox(height: 8),
          Divider(height: 1, color: c.border),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Text(
                  _selected == today
                      ? '${l.calendarToday} · ${DateFormat('d MMMM', 'id').format(_selected)}'
                      : DateFormat('EEEE, d MMMM', 'id').format(_selected),
                  style: t.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              IconButton(
                tooltip: l.calendarAdd,
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.add, size: 20),
                onPressed: () =>
                    showScheduledNoteDialog(context, ref, _selected),
              ),
            ],
          ),
          Expanded(
            child: agenda.isEmpty
                ? Text(
                    l.calendarDayEmpty,
                    style: t.bodySmall?.copyWith(color: MpColors.muted),
                  )
                : ListView(
                    padding: EdgeInsets.zero,
                    children: [for (final n in agenda) _AgendaRow(note: n)],
                  ),
          ),
        ],
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.inMonth,
    required this.isToday,
    required this.selected,
    required this.notes,
    required this.onTap,
  });

  final DateTime day;
  final bool inMonth;
  final bool isToday;
  final bool selected;
  final List<Task> notes;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = MpColors.of(context);
    final open = notes.any((n) => n.status != 'done');
    final fg = isToday
        ? c.background
        : (inMonth ? c.foreground : MpColors.muted);
    return InkWell(
      customBorder: const CircleBorder(),
      onTap: onTap,
      child: SizedBox(
        height: 36,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 26,
              height: 26,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isToday ? c.foreground : null,
                border: selected && !isToday
                    ? Border.all(color: c.foreground)
                    : null,
              ),
              child: Text(
                '${day.day}',
                style: TextStyle(
                  fontSize: 12,
                  color: fg,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
            const SizedBox(height: 2),
            // A dot marks days with notes; grey when all are done.
            Container(
              width: 4,
              height: 4,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: notes.isEmpty
                    ? null
                    : (open ? c.foreground : MpColors.muted),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AgendaRow extends ConsumerWidget {
  const _AgendaRow({required this.note});

  final Task note;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final done = note.status == 'done';
    final at = note.scheduledAt!;
    return InkWell(
      onTap: () => showNoteEditor(context, ref, note),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 56,
              child: Text(
                note.scheduleHasTime
                    ? DateFormat('HH:mm').format(at)
                    : l.calendarAllDay,
                style: const TextStyle(fontSize: 12, color: MpColors.muted),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    note.title,
                    style: TextStyle(
                      fontSize: 13,
                      decoration: done ? TextDecoration.lineThrough : null,
                      color: done ? MpColors.muted : null,
                    ),
                  ),
                  if (note.detail != null)
                    Text(
                      note.detail!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        color: MpColors.muted,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// New note on [day], straight into "Dijadwalkan"; it shows in the inbox too.
Future<void> showScheduledNoteDialog(
  BuildContext context,
  WidgetRef ref,
  DateTime day,
) {
  final l = AppLocalizations.of(context);
  final title = TextEditingController();
  final detail = TextEditingController();
  TimeOfDay? time;
  Future<void> save(BuildContext dialog) async {
    if (title.text.trim().isEmpty) return;
    await ref
        .read(dbProvider)
        .addScheduledNote(
          title.text,
          detail: detail.text,
          at: DateTime(
            day.year,
            day.month,
            day.day,
            time?.hour ?? 0,
            time?.minute ?? 0,
          ),
          hasTime: time != null,
        );
    if (dialog.mounted) Navigator.of(dialog).pop();
  }

  return showDialog<void>(
    context: context,
    builder: (dialog) => StatefulBuilder(
      builder: (dialog, setState) => AlertDialog(
        title: Text(DateFormat('EEEE, d MMMM y', 'id').format(day)),
        content: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: title,
                autofocus: true,
                decoration: InputDecoration(labelText: l.noteTitleLabel),
                onSubmitted: (_) => save(dialog),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: detail,
                minLines: 1,
                maxLines: 4,
                decoration: InputDecoration(labelText: l.noteDetailLabel),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                icon: const Icon(Icons.schedule, size: 16),
                label: Text(
                  time == null ? l.noteAddTime : time!.format(dialog),
                ),
                onPressed: () async {
                  final picked = await showTimePicker(
                    context: dialog,
                    initialTime: time ?? const TimeOfDay(hour: 9, minute: 0),
                  );
                  if (picked != null) setState(() => time = picked);
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialog).pop(),
            child: Text(l.noteCancel),
          ),
          FilledButton(onPressed: () => save(dialog), child: Text(l.noteSave)),
        ],
      ),
    ),
  );
}

class Quote {
  const Quote(this.text, this.by);
  final String text;
  final String by;
}

final quotesProvider = FutureProvider<List<Quote>>((ref) async {
  final raw = await rootBundle.loadString('assets/quotes/id.json');
  return (jsonDecode(raw) as List<dynamic>)
      .map((e) => Quote(e['text'] as String, e['by'] as String))
      .toList();
});

/// A new quote every 30 minutes (same slot = same quote on every device);
/// the arrow skips ahead.
class QuoteCard extends ConsumerStatefulWidget {
  const QuoteCard({super.key});

  @override
  ConsumerState<QuoteCard> createState() => _QuoteCardState();
}

class _QuoteCardState extends ConsumerState<QuoteCard> {
  static const _every = Duration(minutes: 30);
  int _offset = 0;
  Timer? _timer;

  int get _slot =>
      DateTime.now().millisecondsSinceEpoch ~/ _every.inMilliseconds;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(minutes: 1), (_) {
      final slot = _slot;
      if (slot != _shownSlot && mounted) setState(() {});
    });
  }

  int? _shownSlot;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final quotes = ref.watch(quotesProvider).value ?? const <Quote>[];
    if (quotes.isEmpty) return const SizedBox.shrink();
    _shownSlot = _slot;
    final q = quotes[(_shownSlot! + _offset) % quotes.length];
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 16, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(l.quoteTitle, style: t.bodySmall)),
              IconButton(
                tooltip: l.quoteNext,
                icon: const Icon(Icons.arrow_forward, size: 20),
                onPressed: () => setState(() => _offset++),
              ),
            ],
          ),
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '“${q.text}”',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(q.by, style: t.bodySmall, textAlign: TextAlign.center),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
