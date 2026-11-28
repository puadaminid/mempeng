import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme.dart';
import '../../data/db.dart';
import '../../domain/rules.dart';
import '../../l10n/app_localizations.dart';
import '../../state/providers.dart';
import '../../widgets/common.dart';
import '../methods/method.dart';
import '../methods/methods_screen.dart';
import 'matrix_screen.dart';

/// Quick capture (Getting Things Done). Everything goes here first.
class InboxScreen extends ConsumerStatefulWidget {
  const InboxScreen({super.key});

  @override
  ConsumerState<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends ConsumerState<InboxScreen> {
  final _input = TextEditingController();
  final _focus = FocusNode();

  @override
  void dispose() {
    _input.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    final text = _input.text.trim();
    if (text.isEmpty) return;
    await ref.read(dbProvider).addTask(text);
    _input.clear();
    _focus.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final tasks = ref.watch(inboxProvider).value ?? const <Task>[];
    final unsorted = tasks.where((x) => x.important == null).length;
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
            children: [
              Row(
                children: [
                  Expanded(child: Text(l.inboxTitle, style: t.headlineMedium)),
                  const InfoButton(MethodIds.gtd),
                ],
              ),
              Text(l.inboxCount(tasks.length), style: t.bodySmall),
              const SizedBox(height: 16),
              TextField(
                controller: _input,
                focusNode: _focus,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _add(),
                decoration: InputDecoration(
                  hintText: l.inboxAddHint,
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: _add,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              if (tasks.isEmpty) EmptyState(title: l.inboxEmpty),
              for (final task in tasks) _InboxRow(task: task),
            ],
          ),
        ),
        if (unsorted > 0)
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
            child: FilledButton(
              onPressed: () => Navigator.of(context).push(MatrixScreen.route()),
              child: Text(l.inboxSort),
            ),
          ),
      ],
    );
  }
}

class _InboxRow extends ConsumerWidget {
  const _InboxRow({required this.task});
  final Task task;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final q = quadrantOf(task.important, task.urgent);
    final db = ref.read(dbProvider);
    return Dismissible(
      key: ValueKey(task.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 16),
        color: MpColors.of(context).surface,
        child: const Icon(Icons.delete_outline),
      ),
      onDismissed: (_) async {
        await db.deleteTask(task.id);
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l.inboxDeleted),
            action: SnackBarAction(
              label: l.undo,
              onPressed: () => db.into(db.tasks).insert(task),
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: MpColors.of(context).border),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(task.title, style: const TextStyle(fontSize: 16)),
            ),
            if (q != null) ...[
              const SizedBox(width: 8),
              Pill(quadrantShort(l, q), filled: q == Quadrant.doNow),
            ],
          ],
        ),
      ),
    );
  }
}

String quadrantShort(AppLocalizations l, Quadrant q) => switch (q) {
  Quadrant.doNow => l.qDoNowHint,
  Quadrant.schedule => l.qScheduleHint,
  Quadrant.delegate => l.qDelegateHint,
  Quadrant.drop => l.qDropHint,
};
