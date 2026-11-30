import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme.dart';
import '../../domain/rules.dart';
import '../../l10n/app_localizations.dart';
import '../../state/providers.dart';
import '../../widgets/common.dart';
import '../methods/method.dart';
import '../methods/methods_screen.dart';

/// Evening reflection (Self-monitoring): numbers are filled in from the
/// day's sessions; the user writes one thing to improve tomorrow.
class ReflectionScreen extends ConsumerStatefulWidget {
  const ReflectionScreen({super.key, this.journal = false});

  /// Laptop "Jurnal" card: the same reflection, framed as a daily journal
  /// with a larger writing area.
  final bool journal;

  @override
  ConsumerState<ReflectionScreen> createState() => _ReflectionScreenState();
}

class _ReflectionScreenState extends ConsumerState<ReflectionScreen> {
  final _note = TextEditingController();
  String? _loadedFor;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _load(String day) async {
    _loadedFor = day;
    final r = await ref.read(dbProvider).reflectionFor(day);
    if (mounted) _note.text = r?.improveNote ?? '';
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final day = ref.watch(todayProvider);
    if (_loadedFor != day) _load(day);
    final m = ref.watch(metricsProvider);
    final c = MpColors.of(context);

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.journal ? l.journalTitle : l.reflectionTitle,
                      style: t.headlineMedium,
                    ),
                  ),
                  const InfoButton(MethodIds.selfMonitoring),
                ],
              ),
              Text(
                widget.journal ? l.journalSubtitle : l.reflectionSubtitle,
                style: t.bodySmall,
              ),
              const SizedBox(height: 16),
              if (widget.journal)
                // Journal card is small: one compact line of today's numbers
                // so the writing field stays visible.
                Text(
                  '${l.reflectionTopDone}: ${m.topDone}/${m.topChosen} · '
                  '${l.reflectionFocusMin}: ${m.focusMinutes}',
                  style: t.bodySmall,
                )
              else ...[
                SurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.reflectionTopDone, style: t.bodySmall),
                      Text(
                        '${m.topDone} / ${m.topChosen}',
                        style: const TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                SurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.reflectionFocusMin, style: t.bodySmall),
                      Text(
                        '${m.focusMinutes}',
                        style: const TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(3),
                        child: LinearProgressIndicator(
                          minHeight: 6,
                          value: (m.focusMinutes / targetFocusMinutes)
                              .clamp(0, 1)
                              .toDouble(),
                          backgroundColor: c.border,
                          color: c.foreground,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l.reflectionTarget(
                          targetFocusMinutes,
                          m.sessionsDone,
                          m.sessionsStarted,
                        ),
                        style: t.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
              SizedBox(height: widget.journal ? 16 : 24),
              Text(
                widget.journal ? l.journalPrompt : l.reflectionImprove,
                style: t.titleMedium,
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _note,
                maxLines: widget.journal ? 8 : 3,
                minLines: widget.journal ? 5 : 2,
                decoration: InputDecoration(
                  hintText: widget.journal
                      ? l.journalHint
                      : l.reflectionImproveHint,
                ),
              ),
              const SizedBox(height: 16),
              Text(l.reflectionLocal, style: t.bodySmall),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
          child: FilledButton(
            onPressed: () async {
              FocusScope.of(context).unfocus();
              await ref.read(dbProvider).saveReflection(day, m, _note.text);
              if (!context.mounted) return;
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(l.reflectionSaved)));
            },
            child: Text(l.reflectionSave),
          ),
        ),
      ],
    );
  }
}
