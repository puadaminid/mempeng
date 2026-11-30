import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme.dart';
import '../../domain/focus_clock.dart';
import '../../l10n/app_localizations.dart';
import '../../state/focus_controller.dart';
import '../../state/providers.dart';
import '../../widgets/common.dart';

/// Pomodoro screen. While focusing it shows only a large timer on black.
/// Touching the screen reveals Pause, Emergency unlock and capture for 5
/// seconds, then they fade away again. Emergency unlock is therefore always
/// one touch away.
class FocusScreen extends ConsumerStatefulWidget {
  const FocusScreen({super.key});

  static Route<void> route() => PageRouteBuilder(
    fullscreenDialog: true,
    transitionDuration: const Duration(milliseconds: 400),
    pageBuilder: (_, _, _) => const FocusScreen(),
    transitionsBuilder: (_, a, _, child) =>
        FadeTransition(opacity: a, child: child),
  );

  @override
  ConsumerState<FocusScreen> createState() => _FocusScreenState();
}

class _FocusScreenState extends ConsumerState<FocusScreen> {
  Timer? _ticker;
  Timer? _hide;
  bool _controls = false;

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
    _hide?.cancel();
    super.dispose();
  }

  void _reveal() {
    setState(() => _controls = true);
    _hide?.cancel();
    _hide = Timer(const Duration(seconds: 5), () {
      if (mounted) setState(() => _controls = false);
    });
  }

  Future<void> _capture(AppLocalizations l) async {
    _hide?.cancel();
    final text = await showDialog<String>(
      context: context,
      builder: (c) {
        final ctrl = TextEditingController();
        return AlertDialog(
          title: Text(l.focusCapture),
          content: TextField(
            controller: ctrl,
            autofocus: true,
            decoration: InputDecoration(hintText: l.inboxAddHint),
            onSubmitted: (v) => Navigator.pop(c, v),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(c, ctrl.text),
              child: Text(l.planSave),
            ),
          ],
        );
      },
    );
    if (text != null && text.trim().isNotEmpty) {
      await ref.read(dbProvider).addTask(text);
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l.focusCaptured)));
      }
    }
    _reveal();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    ref.read(focusProvider.notifier).useStrings(l);
    final s = ref.watch(focusProvider);
    ref.listen(focusProvider, (prev, next) {
      // PopScope blocks maybePop, so close the screen explicitly when the
      // cycle ends (emergency unlock or finish).
      if (next == null &&
          mounted &&
          (ModalRoute.of(context)?.isCurrent ?? false)) {
        Navigator.of(context).pop();
      }
      if (prev?.phase != FocusPhase.focusDone &&
          next?.phase == FocusPhase.focusDone) {
        ref.read(focusProvider.notifier).acknowledgeEnd();
      }
    });
    if (s == null) return const Scaffold();

    final focusing = s.phase == FocusPhase.focus;
    final c = MpColors.of(context);
    final bg = focusing ? Colors.black : c.background;
    final fg = focusing ? Colors.white : c.foreground;
    final remaining = s.clock.remaining(ref.read(clockProvider)());

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: bg,
        body: SafeArea(
          child: switch (s.phase) {
            FocusPhase.focus || FocusPhase.breakTime => Focus(
              autofocus: true,
              // Laptop: any key shows the controls, like a touch.
              onKeyEvent: (_, e) {
                if (e is KeyDownEvent) _reveal();
                return KeyEventResult.ignored;
              },
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _reveal,
                child: _TimerView(
                  state: s,
                  remaining: remaining,
                  fg: fg,
                  showControls: _controls,
                  onPauseResume: () {
                    final n = ref.read(focusProvider.notifier);
                    s.clock.isPaused ? n.resume(l) : n.pause();
                    _reveal();
                  },
                  onEmergency: () =>
                      ref.read(focusProvider.notifier).emergencyUnlock(),
                  onSkipBreak: () =>
                      ref.read(focusProvider.notifier).skipBreak(l),
                  onCapture: () => _capture(l),
                ),
              ),
            ),
            FocusPhase.focusDone => _EndView(
              fg: fg,
              title: l.focusDoneTitle,
              body: l.focusDoneBody(s.focusMin),
              primary: l.focusStartBreak(s.breakMin),
              onPrimary: () => ref.read(focusProvider.notifier).startBreak(l),
              extra: s.taskId == null ? null : l.focusMarkTaskDone,
              onExtra: () async {
                await ref.read(focusProvider.notifier).markTaskDone();
                await ref.read(focusProvider.notifier).finish();
              },
              secondary: l.focusStop,
              onSecondary: () => ref.read(focusProvider.notifier).finish(),
            ),
            FocusPhase.breakDone => _EndView(
              fg: fg,
              title: s.isSeries ? l.seriesDoneTitle : l.breakDoneTitle,
              body: s.isSeries ? l.seriesDoneBody(s.rounds) : s.taskTitle ?? '',
              primary: l.breakNext,
              onPrimary: () => ref.read(focusProvider.notifier).next(l),
              secondary: l.focusStop,
              onSecondary: () => ref.read(focusProvider.notifier).finish(),
            ),
          },
        ),
      ),
    );
  }
}

class _TimerView extends StatelessWidget {
  const _TimerView({
    required this.state,
    required this.remaining,
    required this.fg,
    required this.showControls,
    required this.onPauseResume,
    required this.onEmergency,
    required this.onSkipBreak,
    required this.onCapture,
  });

  final FocusState state;
  final Duration remaining;
  final Color fg;
  final bool showControls;
  final VoidCallback onPauseResume;
  final VoidCallback onEmergency;
  final VoidCallback onSkipBreak;
  final VoidCallback onCapture;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final focusing = state.phase == FocusPhase.focus;
    final paused = state.clock.isPaused;
    final outline = OutlinedButton.styleFrom(
      foregroundColor: fg,
      side: BorderSide(color: fg.withValues(alpha: 0.6)),
    );
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final fade = reduceMotion
        ? Duration.zero
        : const Duration(milliseconds: 400);

    return SizedBox.expand(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          children: [
            const Spacer(),
            AnimatedOpacity(
              duration: fade,
              opacity: showControls || paused ? 0.4 : 1,
              child: FittedBox(
                child: Text(
                  formatClock(remaining),
                  semanticsLabel: formatClock(remaining),
                  style: TextStyle(
                    color: fg,
                    // Very large on a laptop; FittedBox keeps it inside a phone.
                    fontSize: (MediaQuery.sizeOf(context).shortestSide * 0.32)
                        .clamp(120, 320)
                        .toDouble(),
                    fontWeight: FontWeight.w200,
                    letterSpacing: -4,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
            ),
            AnimatedOpacity(
              duration: fade,
              opacity: showControls ? 1 : 0,
              child: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  [
                    if (state.isSeries)
                      l.focusRoundOf(state.round, state.rounds),
                    if (state.taskTitle != null) state.taskTitle!,
                  ].join(' · '),
                  style: TextStyle(
                    color: fg.withValues(alpha: 0.7),
                    fontSize: 15,
                  ),
                ),
              ),
            ),
            const Spacer(),
            // The controls stay in the tree so the layout never jumps; they only
            // become tappable while visible.
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: IgnorePointer(
                ignoring: !showControls,
                child: AnimatedOpacity(
                  duration: fade,
                  opacity: showControls ? 1 : 0,
                  child: Column(
                    children: [
                      if (focusing) ...[
                        if (state.blocking)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Text(
                              l.focusBlocked,
                              style: TextStyle(
                                color: fg.withValues(alpha: 0.6),
                                fontSize: 13,
                              ),
                            ),
                          ),
                        OutlinedButton(
                          style: outline,
                          onPressed: onPauseResume,
                          child: Text(paused ? l.focusResume : l.focusPause),
                        ),
                        const SizedBox(height: 8),
                        OutlinedButton(
                          style: outline,
                          onPressed: onEmergency,
                          child: Text(l.focusEmergency),
                        ),
                        TextButton(
                          onPressed: onCapture,
                          child: Text(
                            '+ ${l.focusCapture}',
                            style: TextStyle(color: fg),
                          ),
                        ),
                      ] else
                        OutlinedButton(
                          style: outline,
                          onPressed: onSkipBreak,
                          child: Text(l.breakSkip),
                        ),
                      Text(
                        l.focusAutoHide,
                        style: TextStyle(
                          color: fg.withValues(alpha: 0.5),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Minimal focus indicator from the logo: a small dot.
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: fg.withValues(alpha: focusing ? 0.6 : 0.3),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EndView extends StatelessWidget {
  const _EndView({
    required this.fg,
    required this.title,
    required this.body,
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.onSecondary,
    this.extra,
    this.onExtra,
  });

  final Color fg;
  final String title;
  final String body;
  final String primary;
  final VoidCallback onPrimary;
  final String secondary;
  final VoidCallback onSecondary;
  final String? extra;
  final VoidCallback? onExtra;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return NarrowPage(
      maxWidth: 480,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Spacer(),
            Text(
              title,
              textAlign: TextAlign.center,
              style: t.headlineMedium?.copyWith(color: fg),
            ),
            const SizedBox(height: 8),
            Text(
              body,
              textAlign: TextAlign.center,
              style: t.bodyLarge?.copyWith(color: MpColors.muted),
            ),
            const Spacer(),
            FilledButton(onPressed: onPrimary, child: Text(primary)),
            if (extra != null) ...[
              const SizedBox(height: 8),
              OutlinedButton(onPressed: onExtra, child: Text(extra!)),
            ],
            TextButton(onPressed: onSecondary, child: Text(secondary)),
          ],
        ),
      ),
    );
  }
}
