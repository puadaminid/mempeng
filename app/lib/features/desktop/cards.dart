import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../state/providers.dart';
import 'calendar_embed_stub.dart'
    if (dart.library.js_interop) 'calendar_embed_web.dart';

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

/// Google Calendar, embedded from Google in the browser (laptop version).
class CalendarCard extends ConsumerWidget {
  const CalendarCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final src = ref.watch(calendarSourceProvider);
    final url = calendarEmbedUrl(src);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 12, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(l.calendarTitle, style: t.titleMedium)),
              IconButton(
                tooltip: l.calendarSetup,
                icon: const Icon(Icons.edit_calendar_outlined, size: 20),
                onPressed: () => showCalendarSetup(context, ref),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            child: url != null && calendarEmbedSupported
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: calendarEmbed(
                      url,
                      dark: Theme.of(context).brightness == Brightness.dark,
                    ),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        calendarEmbedSupported
                            ? l.calendarEmpty
                            : l.calendarPhoneOnly,
                        style: t.bodySmall,
                      ),
                      const SizedBox(height: 12),
                      if (calendarEmbedSupported)
                        OutlinedButton(
                          onPressed: () => showCalendarSetup(context, ref),
                          child: Text(l.calendarSetup),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

Future<void> showCalendarSetup(BuildContext context, WidgetRef ref) async {
  final l = AppLocalizations.of(context);
  final ctrl = TextEditingController(
    text: ref.read(calendarSourceProvider) ?? '',
  );
  String? error;
  await showDialog<void>(
    context: context,
    builder: (c) => StatefulBuilder(
      builder: (c, setState) => AlertDialog(
        title: Text(l.calendarTitle),
        content: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: ctrl,
                autofocus: true,
                decoration: InputDecoration(
                  labelText: l.calendarFieldLabel,
                  hintText: l.calendarFieldHint,
                  errorText: error,
                ),
              ),
              const SizedBox(height: 12),
              Text(l.calendarNote, style: Theme.of(c).textTheme.bodySmall),
            ],
          ),
        ),
        actions: [
          if (ref.read(calendarSourceProvider) != null)
            TextButton(
              onPressed: () async {
                await ref.read(calendarSourceProvider.notifier).set(null);
                if (c.mounted) Navigator.pop(c);
              },
              child: Text(l.calendarRemove),
            ),
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size(96, 44)),
            onPressed: () async {
              if (calendarEmbedUrl(ctrl.text) == null) {
                setState(() => error = l.calendarInvalid);
                return;
              }
              await ref
                  .read(calendarSourceProvider.notifier)
                  .set(ctrl.text.trim());
              if (c.mounted) Navigator.pop(c);
            },
            child: Text(l.calendarSave),
          ),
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
