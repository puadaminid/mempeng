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

/// Morning planning: choose at most 3 high-impact tasks (Pareto) and mark
/// one as the frog (Eat the Frog). Important tasks from the Eisenhower
/// Matrix are listed first.
class PickTopScreen extends ConsumerStatefulWidget {
  const PickTopScreen({super.key});

  static Route<void> route() =>
      MaterialPageRoute(builder: (_) => const PickTopScreen());

  @override
  ConsumerState<PickTopScreen> createState() => _PickTopScreenState();
}

class _PickTopScreenState extends ConsumerState<PickTopScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await maybeShowIntro(context, ref, MethodIds.pareto);
      if (mounted) await maybeShowIntro(context, ref, MethodIds.eatTheFrog);
    });
  }

  int _rank(Task t) => switch (quadrantOf(t.important, t.urgent)) {
    Quadrant.doNow => 0,
    Quadrant.schedule => 1,
    null => 2,
    Quadrant.delegate => 3,
    Quadrant.drop => 4,
  };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final db = ref.read(dbProvider);
    final day = ref.watch(todayProvider);
    final top = ref.watch(topProvider).value ?? const <Task>[];
    final inbox = [...?ref.watch(inboxProvider).value]
      ..sort((a, b) => _rank(a).compareTo(_rank(b)));

    Future<void> toggle(Task task, bool picked) async {
      if (picked) {
        await db.unpickTop(task.id);
        return;
      }
      try {
        await db.pickTop(task.id, day);
        if (top.where((x) => x.isFrog).isEmpty) {
          await db.setFrog(task.id, day, true);
        }
      } on TopLimitReached {
        if (!context.mounted) return;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l.pickLimit)));
      }
    }

    Widget row(Task task, bool picked) => Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: MpColors.of(context).border)),
      ),
      child: Row(
        children: [
          Checkbox(value: picked, onChanged: (_) => toggle(task, picked)),
          Expanded(
            child: GestureDetector(
              onTap: () => toggle(task, picked),
              child: Text(task.title, style: const TextStyle(fontSize: 16)),
            ),
          ),
          if (picked)
            IconButton(
              tooltip: l.frogToggle,
              onPressed: () => db.setFrog(task.id, day, !task.isFrog),
              icon: task.isFrog
                  ? Pill(l.tagFrog, filled: true)
                  : Pill(l.tagFrog),
            ),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(l.pickTitle),
        actions: const [InfoButton(MethodIds.pareto)],
      ),
      body: SafeArea(
        child: NarrowPage(
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  children: [
                    Text(l.pickSubtitle, style: t.bodySmall),
                    const SizedBox(height: 12),
                    for (final task in top) row(task, true),
                    if (inbox.isEmpty && top.isEmpty)
                      EmptyState(title: l.pickEmpty),
                    for (final task in inbox) row(task, false),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(24),
                child: FilledButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(l.pickDone),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
