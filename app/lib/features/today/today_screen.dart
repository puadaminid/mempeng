import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme.dart';
import '../../data/db.dart';
import '../../domain/rules.dart';
import '../../l10n/app_localizations.dart';
import '../../state/focus_controller.dart';
import '../../state/providers.dart';
import '../../widgets/common.dart';
import '../methods/method.dart';
import '../methods/methods_screen.dart';
import '../settings/settings_screen.dart';
import 'pick_top_screen.dart';
import 'task_plan_sheet.dart';

final _yesterdayNoteProvider = FutureProvider<String?>((ref) async {
  final r = await ref
      .watch(dbProvider)
      .lastReflectionBefore(ref.watch(todayProvider));
  final note = r?.improveNote.trim();
  return (note == null || note.isEmpty) ? null : note;
});

class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key, this.compact = false});

  /// Laptop layout: the Pomodoro panel next to it owns the start button and
  /// the header owns settings, so they are left out here.
  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final top = ref.watch(topProvider).value ?? const <Task>[];
    final metrics = ref.watch(metricsProvider);
    final note = ref.watch(_yesterdayNoteProvider).value;
    final open = top.where((x) => x.status == 'open').toList();
    final next = open.isEmpty ? null : open.first;
    final frog = top.where((x) => x.isFrog && x.status == 'open').firstOrNull;
    final date = DateFormat('EEEE, d MMM', 'id').format(DateTime.now());

    Future<void> pick() async {
      await Navigator.of(context).push(PickTopScreen.route());
    }

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
            children: [
              Row(
                children: [
                  Expanded(child: Text(l.tabToday, style: t.headlineMedium)),
                  if (!compact)
                    IconButton(
                      tooltip: l.settingsTitle,
                      icon: const Icon(Icons.tune),
                      onPressed: () =>
                          Navigator.of(context).push(SettingsScreen.route()),
                    ),
                ],
              ),
              Text('$date · ${l.todayChosen(top.length)}', style: t.bodySmall),
              const SizedBox(height: 16),
              if (note != null) ...[
                Text(l.todayYesterdayNote(note), style: t.bodySmall),
                const SizedBox(height: 12),
              ],
              if (top.isEmpty)
                EmptyState(title: l.todayEmptyTitle, body: l.todayEmptyBody)
              else ...[
                for (final task in top) _TopRow(task: task),
                if (top.length < maxTopPerDay)
                  _AddRow(label: l.todayPickMore, onTap: pick),
                if (frog != null &&
                    frog.ifWhen != null &&
                    frog.thenAction != null) ...[
                  const SizedBox(height: 16),
                  SurfaceCard(
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(text: '${l.ifLabel} ', style: t.bodySmall),
                          TextSpan(text: '${frog.ifWhen}, '),
                          TextSpan(text: '${l.thenLabel} ', style: t.bodySmall),
                          TextSpan(text: frog.thenAction),
                        ],
                      ),
                    ),
                  ),
                ],
                if (open.isEmpty) ...[
                  const SizedBox(height: 24),
                  Text(
                    l.todayAllDone,
                    style: t.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                ],
              ],
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
          child: Column(
            children: [
              Text(
                l.todayFocusProgress(metrics.focusMinutes, targetFocusMinutes),
                style: t.bodySmall,
              ),
              const SizedBox(height: 8),
              if (top.isEmpty)
                FilledButton(onPressed: pick, child: Text(l.todayPick))
              else if (next != null && !compact)
                FilledButton(
                  onPressed: () async {
                    await maybeShowIntro(context, ref, MethodIds.pomodoro);
                    if (!context.mounted) return;
                    await ref.read(focusProvider.notifier).start(l, task: next);
                  },
                  child: Text(
                    l.todayStartFocus(next.isFrog ? l.tagFrog : next.title),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TopRow extends ConsumerWidget {
  const _TopRow({required this.task});
  final Task task;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final done = task.status == 'done';
    return InkWell(
      onTap: () => showTaskPlanSheet(context, task),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: MpColors.of(context).border),
          ),
        ),
        child: Row(
          children: [
            Checkbox(
              value: done,
              onChanged: (v) =>
                  ref.read(dbProvider).setDone(task.id, v ?? false),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: TextStyle(
                      fontSize: 16,
                      decoration: done ? TextDecoration.lineThrough : null,
                      color: done ? MpColors.muted : null,
                    ),
                  ),
                  if (task.outcome != null)
                    Text(
                      task.outcome!,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            if (task.isFrog)
              GestureDetector(
                onTap: () => openMethod(context, ref, MethodIds.eatTheFrog),
                child: Pill('${l.tagFrog} ⓘ', filled: true),
              )
            else
              Pill(l.tagTop),
          ],
        ),
      ),
    );
  }
}

class _AddRow extends StatelessWidget {
  const _AddRow({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 56,
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: MpColors.of(context).border),
          ),
        ),
        child: Row(
          children: [
            const SizedBox(width: 12),
            const Icon(Icons.add, size: 20, color: MpColors.muted),
            const SizedBox(width: 16),
            Text(
              label,
              style: const TextStyle(color: MpColors.muted, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
