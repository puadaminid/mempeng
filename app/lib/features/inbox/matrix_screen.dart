import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme.dart';
import '../../data/db.dart';
import '../../l10n/app_localizations.dart';
import '../../state/providers.dart';
import '../../widgets/common.dart';
import '../methods/method.dart';
import '../methods/methods_screen.dart';

/// Eisenhower Matrix: one task at a time, tapped into one of 4 quadrants.
class MatrixScreen extends ConsumerStatefulWidget {
  const MatrixScreen({super.key});

  static Route<void> route() =>
      MaterialPageRoute(builder: (_) => const MatrixScreen());

  @override
  ConsumerState<MatrixScreen> createState() => _MatrixScreenState();
}

class _MatrixScreenState extends ConsumerState<MatrixScreen> {
  final _skipped = <int>{};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => maybeShowIntro(context, ref, MethodIds.eisenhower),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final tasks = ref.watch(inboxProvider).value ?? const <Task>[];
    final queue = tasks
        .where((x) => x.important == null && !_skipped.contains(x.id))
        .toList();
    final current = queue.isEmpty ? null : queue.last; // oldest first

    Widget cell(
      String title,
      String hint,
      bool important,
      bool urgent,
      bool strong,
    ) {
      final c = MpColors.of(context);
      return Expanded(
        child: Material(
          color: strong ? c.foreground : c.surface,
          borderRadius: BorderRadius.circular(14),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: current == null
                ? null
                : () => ref
                      .read(dbProvider)
                      .sortTask(
                        current.id,
                        important: important,
                        urgent: urgent,
                      ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: strong ? c.background : c.foreground,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    hint,
                    style: TextStyle(
                      fontSize: 13,
                      color: strong ? c.background : MpColors.muted,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l.matrixTitle),
        actions: const [InfoButton(MethodIds.eisenhower)],
      ),
      body: SafeArea(
        child: NarrowPage(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: current == null
                ? Column(
                    children: [
                      Expanded(
                        child: Center(child: EmptyState(title: l.matrixDone)),
                      ),
                      FilledButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text(l.pickDone),
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(l.matrixSubtitle, style: t.bodySmall),
                      const SizedBox(height: 16),
                      SurfaceCard(
                        padding: 24,
                        child: Text(
                          current.title,
                          textAlign: TextAlign.center,
                          style: t.titleMedium,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Expanded(
                        child: Column(
                          children: [
                            Expanded(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  cell(
                                    l.qDoNow,
                                    l.qDoNowHint,
                                    true,
                                    true,
                                    true,
                                  ),
                                  const SizedBox(width: 8),
                                  cell(
                                    l.qSchedule,
                                    l.qScheduleHint,
                                    true,
                                    false,
                                    false,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Expanded(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  cell(
                                    l.qDelegate,
                                    l.qDelegateHint,
                                    false,
                                    true,
                                    false,
                                  ),
                                  const SizedBox(width: 8),
                                  cell(
                                    l.qDrop,
                                    l.qDropHint,
                                    false,
                                    false,
                                    false,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      OutlinedButton(
                        onPressed: () =>
                            setState(() => _skipped.add(current.id)),
                        child: Text(l.matrixSkip),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
