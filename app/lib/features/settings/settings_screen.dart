import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../services/blocker.dart';
import '../../services/notifications.dart';
import '../../state/providers.dart';
import '../methods/method.dart';
import '../methods/methods_screen.dart';
import '../../widgets/common.dart';

final _blockPermissionProvider = FutureProvider.autoDispose<bool>(
  (ref) => ref.read(blockerProvider).hasPermission(),
);

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  static Route<void> route() =>
      MaterialPageRoute(builder: (_) => const SettingsScreen());

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
    // Returning from the system permission screen.
    if (s == AppLifecycleState.resumed) {
      ref.invalidate(_blockPermissionProvider);
    }
  }

  String _time(int? minute, AppLocalizations l) {
    if (minute == null) return l.off;
    return '${(minute ~/ 60).toString().padLeft(2, '0')}.${(minute % 60).toString().padLeft(2, '0')}';
  }

  Future<int?> _pickTime(int? current, int fallback) async {
    final m = current ?? fallback;
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: m ~/ 60, minute: m % 60),
    );
    return t == null ? null : t.hour * 60 + t.minute;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final s = ref.watch(settingsProvider);
    final ctrl = ref.read(settingsProvider.notifier);
    final alerts = ref.read(alertsProvider);
    final blocker = ref.read(blockerProvider);

    Widget header(String text, [String? methodId]) => Padding(
      padding: const EdgeInsets.only(top: 28, bottom: 4),
      child: Row(
        children: [
          Expanded(child: Text(text, style: t.titleMedium)),
          if (methodId != null) InfoButton(methodId),
        ],
      ),
    );

    Widget stepper(
      String label,
      int value,
      int min,
      int max,
      int step,
      ValueChanged<int> set, {
      String Function(int)? format,
    }) => Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: MpColors.of(context).border)),
      ),
      child: Row(
        children: [
          Expanded(child: Text(label, style: t.bodyLarge)),
          IconButton(
            onPressed: value > min ? () => set(value - step) : null,
            icon: const Icon(Icons.remove),
          ),
          SizedBox(
            width: 80,
            child: Text(
              (format ?? l.minutes)(value),
              textAlign: TextAlign.center,
              style: t.bodyLarge,
            ),
          ),
          IconButton(
            onPressed: value < max ? () => set(value + step) : null,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text(l.settingsTitle)),
      body: NarrowPage(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
          children: [
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.settingsDarkMode),
              value: s.darkMode,
              onChanged: ctrl.setDarkMode,
            ),
            header(l.settingsTimer, MethodIds.pomodoro),
            stepper(
              l.settingsFocusMin,
              s.focusMin,
              10,
              60,
              5,
              ctrl.setFocusMin,
            ),
            stepper(l.settingsBreakMin, s.breakMin, 3, 15, 1, ctrl.setBreakMin),
            stepper(
              l.settingsRounds,
              s.rounds,
              1,
              maxRounds,
              1,
              ctrl.setRounds,
              format: l.roundsCount,
            ),

            header(l.settingsSound),
            RadioGroup<ChimeTone>(
              groupValue: s.tone,
              onChanged: (v) => v == null ? null : ctrl.setTone(v),
              child: Column(
                children: [
                  for (final (tone, label) in [
                    (ChimeTone.bell, l.toneBell),
                    (ChimeTone.wood, l.toneWood),
                    (ChimeTone.vibrateOnly, l.toneVibrate),
                  ])
                    RadioListTile<ChimeTone>(
                      contentPadding: EdgeInsets.zero,
                      value: tone,
                      title: Text(label),
                    ),
                ],
              ),
            ),
            if (kIsWeb)
              Text(l.settingsSoundNoteLaptop, style: t.bodySmall)
            else if (defaultTargetPlatform == TargetPlatform.iOS)
              Text(l.settingsSoundNoteIos, style: t.bodySmall),

            header(l.settingsReminders),
            if (!alerts.supportsScheduledReminders)
              Text(l.settingsRemindersLaptop, style: t.bodyMedium)
            else ...[
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l.settingsMorning),
                trailing: Text(_time(s.morningMinute, l), style: t.bodyLarge),
                onTap: () async {
                  final m = await _pickTime(s.morningMinute, 7 * 60);
                  if (m == null) return;
                  await ctrl.setMorning(m);
                  await alerts.setDaily(
                    NotificationIds.morning,
                    m,
                    l.notifMorningTitle,
                    l.notifMorningBody,
                  );
                },
                onLongPress: () async {
                  await ctrl.setMorning(null);
                  await alerts.setDaily(NotificationIds.morning, null, '', '');
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l.settingsEvening),
                trailing: Text(_time(s.eveningMinute, l), style: t.bodyLarge),
                onTap: () async {
                  final m = await _pickTime(s.eveningMinute, 21 * 60);
                  if (m == null) return;
                  await ctrl.setEvening(m);
                  await alerts.setDaily(
                    NotificationIds.evening,
                    m,
                    l.notifEveningTitle,
                    l.notifEveningBody,
                  );
                },
                onLongPress: () async {
                  await ctrl.setEvening(null);
                  await alerts.setDaily(NotificationIds.evening, null, '', '');
                },
              ),
            ],

            header(l.settingsBlock, MethodIds.notifications),
            if (blocker.support == BlockerSupport.supported) ...[
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l.settingsBlockToggle),
                value: s.blockEnabled,
                onChanged: ctrl.setBlockEnabled,
              ),
              ref
                  .watch(_blockPermissionProvider)
                  .when(
                    data: (granted) => granted
                        ? Text(l.settingsBlockGranted, style: t.bodySmall)
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                l.settingsBlockPermission,
                                style: t.bodyMedium,
                              ),
                              const SizedBox(height: 8),
                              OutlinedButton(
                                onPressed: blocker.requestPermission,
                                child: Text(l.settingsBlockGrant),
                              ),
                            ],
                          ),
                    loading: () => const SizedBox.shrink(),
                    error: (_, _) => const SizedBox.shrink(),
                  ),
              const SizedBox(height: 8),
              Text(l.settingsBlockAndroidNote, style: t.bodySmall),
            ] else if (blocker.support == BlockerSupport.unavailable)
              Text(l.settingsBlockLaptop, style: t.bodyMedium)
            else
              Text(l.settingsBlockIos, style: t.bodyMedium),

            const SizedBox(height: 32),
            Text(l.settingsPrivacy, style: t.bodySmall),
          ],
        ),
      ),
    );
  }
}
