import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme.dart';
import '../../data/db.dart';
import '../../domain/focus_clock.dart';
import '../../l10n/app_localizations.dart';
import '../../services/floating_timer.dart';
import '../../state/focus_controller.dart';
import '../../state/providers.dart';
import '../methods/method.dart';
import '../methods/methods_screen.dart';

/// Laptop: the Pomodoro timer lives on the main page instead of covering
/// the screen, and can float in a small always-on-top window
/// (Picture-in-Picture) while you work in other apps.
class FocusPanel extends ConsumerStatefulWidget {
  const FocusPanel({super.key, this.compact = false});

  /// Dashboard card size: icon buttons, smaller heading.
  final bool compact;

  @override
  ConsumerState<FocusPanel> createState() => _FocusPanelState();
}

class _FocusPanelState extends ConsumerState<FocusPanel> {
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      ref.read(focusProvider.notifier).tick();
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  /// Opening PiP must happen inside the click, before anything is awaited.
  void _float() {
    final f = ref.read(floatingTimerProvider);
    if (!f.supported) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).floatUnsupported)),
      );
      return;
    }
    f.open();
  }

  Future<void> _start(Task? next) async {
    final l = AppLocalizations.of(context);
    if (ref.read(floatingTimerProvider).supported) _float();
    ref.read(focusProvider.notifier).useStrings(l);
    await ref.read(focusProvider.notifier).start(l, task: next);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    ref.read(focusProvider.notifier).useStrings(l);
    final s = ref.watch(focusProvider);
    final settings = ref.watch(settingsProvider);
    final top = ref.watch(topProvider).value ?? const <Task>[];
    final next = top.where((x) => x.status == 'open').firstOrNull;
    final now = ref.read(clockProvider)();
    final ctrl = ref.read(focusProvider.notifier);
    final floating = ref.watch(floatingTimerProvider);

    final (String time, String? sub, String? status) = switch (s?.phase) {
      null => (
        formatClock(Duration(minutes: settings.focusMin)),
        next == null
            ? l.focusPanelFree
            : l.focusPanelNext(
                next.isFrog ? '${l.tagFrog} · ${next.title}' : next.title,
              ),
        null,
      ),
      FocusPhase.focus => (
        formatClock(s!.clock.remaining(now)),
        s.taskTitle,
        _withRound(s, l, s.clock.isPaused ? l.floatPaused : null),
      ),
      FocusPhase.focusDone => (
        '00:00',
        l.focusDoneBody(s!.focusMin),
        l.focusDoneTitle,
      ),
      FocusPhase.breakTime => (
        formatClock(s!.clock.remaining(now)),
        s.taskTitle,
        _withRound(s, l, l.floatBreak),
      ),
      FocusPhase.breakDone => (
        '00:00',
        s!.isSeries ? l.seriesDoneBody(s.rounds) : s.taskTitle,
        s.isSeries ? l.seriesDoneTitle : l.breakDoneTitle,
      ),
    };
    final dim = s?.clock.isPaused == true || s == null;

    // Compact (dashboard card): icon buttons for the running session so
    // everything fits in a small card.
    Widget iconBtn(IconData icon, String tip, VoidCallback onTap) =>
        IconButton.outlined(
          tooltip: tip,
          onPressed: onTap,
          icon: Icon(icon, size: 20),
        );
    final buttons = <Widget>[
      if (s == null) ...[
        _RoundsPicker(
          value: settings.rounds,
          onChanged: ref.read(settingsProvider.notifier).setRounds,
        ),
        const SizedBox(height: 8),
        FilledButton(onPressed: () => _start(next), child: Text(l.focusStart)),
        if (!widget.compact)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              settings.rounds > 1
                  ? l.roundsHint
                  : floating.supported
                  ? l.floatHint
                  : '',
              textAlign: TextAlign.center,
              style: t.bodySmall,
            ),
          ),
      ] else if (s.phase == FocusPhase.focus && widget.compact) ...[
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            iconBtn(
              s.clock.isPaused ? Icons.play_arrow : Icons.pause,
              s.clock.isPaused ? l.focusResume : l.focusPause,
              () => s.clock.isPaused ? ctrl.resume(l) : ctrl.pause(),
            ),
            if (floating.supported) ...[
              const SizedBox(width: 12),
              iconBtn(
                Icons.picture_in_picture_alt_outlined,
                l.floatOpen,
                _float,
              ),
            ],
            const SizedBox(width: 12),
            s.blocking
                ? iconBtn(
                    Icons.lock_open,
                    l.focusEmergency,
                    ctrl.emergencyUnlock,
                  )
                : iconBtn(Icons.stop, l.focusStopSession, ctrl.finish),
          ],
        ),
      ] else if (s.phase == FocusPhase.focus) ...[
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () =>
                    s.clock.isPaused ? ctrl.resume(l) : ctrl.pause(),
                child: Text(s.clock.isPaused ? l.focusResume : l.focusPause),
              ),
            ),
            if (floating.supported) ...[
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _float,
                  icon: const Icon(
                    Icons.picture_in_picture_alt_outlined,
                    size: 18,
                  ),
                  label: Text(l.floatOpen),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 8),
        if (s.blocking)
          OutlinedButton(
            onPressed: ctrl.emergencyUnlock,
            child: Text(l.focusEmergency),
          )
        else
          TextButton(onPressed: ctrl.finish, child: Text(l.focusStopSession)),
      ] else if (s.phase == FocusPhase.focusDone) ...[
        FilledButton(
          onPressed: () => ctrl.startBreak(l),
          child: Text(l.focusStartBreak(s.breakMin)),
        ),
        if (s.taskId != null && !widget.compact) ...[
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () async {
              await ctrl.markTaskDone();
              await ctrl.finish();
            },
            child: Text(l.focusMarkTaskDone),
          ),
        ],
        TextButton(onPressed: ctrl.finish, child: Text(l.focusStop)),
      ] else if (s.phase == FocusPhase.breakTime) ...[
        OutlinedButton(
          onPressed: () => ctrl.skipBreak(l),
          child: Text(l.breakSkip),
        ),
      ] else ...[
        FilledButton(onPressed: () => ctrl.next(l), child: Text(l.breakNext)),
        TextButton(onPressed: ctrl.finish, child: Text(l.focusStop)),
      ],
    ];

    final pad = widget.compact ? 20.0 : 32.0;
    return Padding(
      padding: EdgeInsets.fromLTRB(pad, 16, pad, 16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Pomodoro',
                  style: widget.compact ? t.titleMedium : t.headlineMedium,
                ),
              ),
              const InfoButton(MethodIds.pomodoro),
            ],
          ),
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (status != null)
                    Text(
                      status,
                      style: t.bodyMedium?.copyWith(color: MpColors.muted),
                    ),
                  Flexible(
                    child: FittedBox(
                      child: Text(
                        time,
                        style: TextStyle(
                          fontSize: 160,
                          fontWeight: FontWeight.w200,
                          letterSpacing: -4,
                          color: dim ? MpColors.muted : null,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),
                  ),
                  if (sub != null)
                    Text(
                      sub,
                      textAlign: TextAlign.center,
                      maxLines: widget.compact ? 1 : 2,
                      overflow: TextOverflow.ellipsis,
                      style: (widget.compact ? t.bodySmall : t.bodyLarge)
                          ?.copyWith(color: MpColors.muted),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: buttons,
            ),
          ),
        ],
      ),
    );
  }
}

/// "Sesi 1 dari 3 · jeda" while a series runs; [status] alone otherwise.
String? _withRound(FocusState s, AppLocalizations l, String? status) {
  if (!s.isSeries) return status;
  final round = l.focusRoundOf(s.round, s.rounds);
  return status == null ? round : '$round · $status';
}

/// Session count before starting: "− 2 sesi +". One session keeps the
/// classic flow (you start the break yourself); more run on their own.
class _RoundsPicker extends StatelessWidget {
  const _RoundsPicker({required this.value, required this.onChanged});

  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          tooltip: '-1',
          visualDensity: VisualDensity.compact,
          onPressed: value > 1 ? () => onChanged(value - 1) : null,
          icon: const Icon(Icons.remove, size: 18),
        ),
        SizedBox(
          width: 72,
          child: Text(
            l.roundsCount(value),
            textAlign: TextAlign.center,
            style: t.bodyMedium,
          ),
        ),
        IconButton(
          tooltip: '+1',
          visualDensity: VisualDensity.compact,
          onPressed: value < maxRounds ? () => onChanged(value + 1) : null,
          icon: const Icon(Icons.add, size: 18),
        ),
      ],
    );
  }
}

/// The frame shown in the floating window, derived from the focus state.
FloatingFrame floatingFrameFor(
  FocusState? s,
  AppSettings settings,
  DateTime now,
  AppLocalizations l,
) {
  return switch (s?.phase) {
    null => FloatingFrame(
      time: formatClock(Duration(minutes: settings.focusMin)),
      paused: true,
    ),
    FocusPhase.focus => FloatingFrame(
      time: formatClock(s!.clock.remaining(now)),
      label: s.taskTitle,
      status: _withRound(s, l, s.clock.isPaused ? l.floatPaused : null),
      paused: s.clock.isPaused,
    ),
    FocusPhase.focusDone => FloatingFrame(
      time: '00:00',
      label: s!.taskTitle,
      status: l.floatDone,
    ),
    FocusPhase.breakTime => FloatingFrame(
      time: formatClock(s!.clock.remaining(now)),
      status: _withRound(s, l, l.floatBreak),
      light: true,
    ),
    FocusPhase.breakDone => FloatingFrame(
      time: '00:00',
      status: s!.isSeries ? l.seriesDoneTitle : l.breakDoneTitle,
      light: true,
    ),
  };
}
