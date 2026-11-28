import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/db.dart';
import '../../l10n/app_localizations.dart';
import '../../state/providers.dart';
import '../methods/method.dart';
import '../methods/methods_screen.dart';

/// Plan for one priority task: a clear outcome (Goal Setting) and an
/// "if–then" plan (Implementation Intentions), with an optional reminder.
Future<void> showTaskPlanSheet(BuildContext context, Task task) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _PlanSheet(task: task),
  );
}

class _PlanSheet extends ConsumerStatefulWidget {
  const _PlanSheet({required this.task});
  final Task task;

  @override
  ConsumerState<_PlanSheet> createState() => _PlanSheetState();
}

class _PlanSheetState extends ConsumerState<_PlanSheet> {
  late final _outcome = TextEditingController(text: widget.task.outcome);
  late final _if = TextEditingController(text: widget.task.ifWhen);
  late final _then = TextEditingController(text: widget.task.thenAction);
  late DateTime? _remind = widget.task.remindAt;
  bool _showError = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => maybeShowIntro(context, ref, MethodIds.implementationIntentions),
    );
  }

  @override
  void dispose() {
    _outcome.dispose();
    _if.dispose();
    _then.dispose();
    super.dispose();
  }

  Future<void> _pickTime() async {
    final now = DateTime.now();
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(
        _remind ?? now.add(const Duration(hours: 1)),
      ),
    );
    if (picked == null) return;
    var at = DateTime(now.year, now.month, now.day, picked.hour, picked.minute);
    if (!at.isAfter(now)) at = at.add(const Duration(days: 1));
    setState(() => _remind = at);
  }

  Future<void> _save() async {
    final l = AppLocalizations.of(context);
    if (_outcome.text.trim().isEmpty) {
      setState(() => _showError = true);
      return;
    }
    await ref
        .read(dbProvider)
        .savePlan(
          widget.task.id,
          outcome: _outcome.text,
          ifWhen: _if.text,
          thenAction: _then.text,
          remindAt: _remind,
        );
    final action = _then.text.trim().isEmpty
        ? widget.task.title
        : _then.text.trim();
    await ref
        .read(alertsProvider)
        .setIfThen(
          widget.task.id,
          _remind,
          l.notifIfThenTitle(action),
          _if.text.trim().isEmpty
              ? widget.task.title
              : '${l.ifLabel} ${_if.text.trim()}',
        );
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final loc = MaterialLocalizations.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(widget.task.title, style: t.titleMedium),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: Text(l.planOutcome, style: t.titleMedium)),
                const InfoButton(MethodIds.goalSetting),
              ],
            ),
            TextField(
              controller: _outcome,
              decoration: InputDecoration(
                hintText: l.planOutcomeHint,
                errorText: _showError ? l.planOutcomeRequired : null,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${l.ifLabel}… ${l.thenLabel}…',
                    style: t.titleMedium,
                  ),
                ),
                const InfoButton(MethodIds.implementationIntentions),
              ],
            ),
            TextField(
              controller: _if,
              decoration: InputDecoration(
                labelText: l.planIf,
                hintText: l.planIfHint,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _then,
              decoration: InputDecoration(
                labelText: l.planThen,
                hintText: l.planThenHint,
              ),
            ),
            const SizedBox(height: 8),
            if (ref.read(alertsProvider).supportsScheduledReminders)
              Row(
                children: [
                  Expanded(child: Text(l.planRemind, style: t.bodyMedium)),
                  TextButton(
                    onPressed: _pickTime,
                    child: Text(
                      _remind == null
                          ? l.planRemindNone
                          : loc.formatTimeOfDay(
                              TimeOfDay.fromDateTime(_remind!),
                              alwaysUse24HourFormat: true,
                            ),
                    ),
                  ),
                  if (_remind != null)
                    IconButton(
                      onPressed: () => setState(() => _remind = null),
                      icon: const Icon(Icons.close, size: 18),
                    ),
                ],
              ),
            const SizedBox(height: 16),
            FilledButton(onPressed: _save, child: Text(l.planSave)),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () async {
                await ref.read(dbProvider).unpickTop(widget.task.id);
                await ref
                    .read(alertsProvider)
                    .setIfThen(widget.task.id, null, '', '');
                if (context.mounted) Navigator.pop(context);
              },
              child: Text(l.planRemove),
            ),
          ],
        ),
      ),
    );
  }
}
