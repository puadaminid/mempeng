import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../state/providers.dart';
import '../../widgets/common.dart';
import 'method.dart';

String evidenceLabel(AppLocalizations l, Evidence e) => switch (e) {
  Evidence.strong => l.evidenceStrong,
  Evidence.moderate => l.evidenceModerate,
  Evidence.practice => l.evidencePractice,
};

class MethodsScreen extends ConsumerWidget {
  const MethodsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final methods = ref.watch(methodsProvider);
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
      children: [
        Text(l.methodsTitle, style: t.headlineMedium),
        const SizedBox(height: 4),
        Text(l.methodsSubtitle, style: t.bodySmall),
        const SizedBox(height: 16),
        ...?methods.value?.map((m) => _MethodRow(method: m)),
        const SizedBox(height: 24),
        Text(l.methodHonesty, style: t.bodySmall),
      ],
    );
  }
}

class _MethodRow extends StatelessWidget {
  const _MethodRow({required this.method});
  final Method method;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return InkWell(
      onTap: () => Navigator.of(context).push(MethodDetailScreen.route(method)),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: MpColors.of(context).border),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    method.name,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    method.summary,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Pill(
              evidenceLabel(l, method.evidence),
              filled: method.evidence == Evidence.strong,
            ),
          ],
        ),
      ),
    );
  }
}

class MethodDetailScreen extends StatelessWidget {
  const MethodDetailScreen({super.key, required this.method});
  final Method method;

  static Route<void> route(Method m) =>
      MaterialPageRoute(builder: (_) => MethodDetailScreen(method: m));

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    Widget section(String title, String body) => Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: t.titleMedium),
          const SizedBox(height: 6),
          Text(body, style: t.bodyLarge?.copyWith(height: 1.5)),
        ],
      ),
    );
    return Scaffold(
      appBar: AppBar(),
      body: NarrowPage(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
          children: [
            Text(method.name, style: t.headlineMedium),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: Pill(
                evidenceLabel(l, method.evidence),
                filled: method.evidence == Evidence.strong,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              method.summary,
              style: t.titleMedium?.copyWith(fontWeight: FontWeight.w400),
            ),
            section(l.methodWhat, method.what),
            section(l.methodHow, method.how),
            section(l.methodOrigin, method.origin),
            section(l.methodResearch, method.research),
            section(
              l.methodSources,
              method.sources.map((s) => '• $s').join('\n'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Opens a method's page by id, e.g. from an (i) icon next to a feature.
Future<void> openMethod(BuildContext context, WidgetRef ref, String id) async {
  final list = await ref.read(methodsProvider.future);
  final m = list.where((m) => m.id == id).firstOrNull;
  if (m != null && context.mounted) {
    await Navigator.of(context).push(MethodDetailScreen.route(m));
  }
}

/// The first time a feature is used, show a short intro card for the
/// method behind it, with a link to the full page. Never shown again.
Future<void> maybeShowIntro(
  BuildContext context,
  WidgetRef ref,
  String id,
) async {
  if (ref.read(settingsProvider).seenIntros.contains(id)) return;
  final list = await ref.read(methodsProvider.future);
  final m = list.where((m) => m.id == id).firstOrNull;
  if (m == null || !context.mounted) return;
  await ref.read(settingsProvider.notifier).markIntroSeen(id);
  if (!context.mounted) return;
  final l = AppLocalizations.of(context);
  final readMore = await showModalBottomSheet<bool>(
    context: context,
    showDragHandle: true,
    builder: (c) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l.introTitle(m.name),
              style: Theme.of(c).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(m.summary, style: Theme.of(c).textTheme.bodyLarge),
            const SizedBox(height: 8),
            Text(m.how, style: Theme.of(c).textTheme.bodySmall),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () => Navigator.pop(c, false),
              child: Text(l.methodGotIt),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () => Navigator.pop(c, true),
              child: Text(l.methodReadMore),
            ),
          ],
        ),
      ),
    ),
  );
  if (readMore == true && context.mounted) {
    await Navigator.of(context).push(MethodDetailScreen.route(m));
  }
}

class InfoButton extends ConsumerWidget {
  const InfoButton(this.methodId, {super.key});
  final String methodId;

  @override
  Widget build(BuildContext context, WidgetRef ref) => IconButton(
    tooltip: AppLocalizations.of(context).methodWhat,
    icon: const Icon(Icons.info_outline),
    onPressed: () => openMethod(context, ref, methodId),
  );
}
