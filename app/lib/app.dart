import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/theme.dart';
import 'features/focus/focus_panel.dart';
import 'features/focus/focus_screen.dart';
import 'features/inbox/inbox_screen.dart';
import 'features/methods/methods_screen.dart';
import 'features/reflection/reflection_screen.dart';
import 'features/settings/settings_screen.dart';
import 'features/today/today_screen.dart';
import 'l10n/app_localizations.dart';
import 'state/focus_controller.dart';
import 'state/providers.dart';
import 'widgets/common.dart';

class MempengApp extends ConsumerWidget {
  const MempengApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dark = ref.watch(settingsProvider.select((s) => s.darkMode));
    return MaterialApp(
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      onGenerateTitle: (c) => AppLocalizations.of(c).appName,
      debugShowCheckedModeBanner: false,
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      locale: const Locale('id'),
      supportedLocales: AppLocalizations.supportedLocales,
      // material_ui ships its own localization delegates; the ones in the
      // generated AppLocalizations list come from the older
      // flutter_localizations package and are not picked up.
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      home: const HomeShell(),
    );
  }
}

class HomeShell extends ConsumerStatefulWidget {
  const HomeShell({super.key});

  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell>
    with WidgetsBindingObserver {
  int _tab = 0;
  bool _focusOpen = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(alertsProvider).requestPermissions();
      _openFocusIfActive();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
    if (s == AppLifecycleState.resumed) {
      ref.read(todayProvider.notifier).refresh();
      ref.read(focusProvider.notifier).tick();
      _openFocusIfActive();
    }
  }

  /// A running cycle always takes over the screen, also after a restart.
  Future<void> _openFocusIfActive() async {
    if (_focusOpen || ref.read(focusProvider) == null || !mounted) return;
    // Laptop: the timer stays on the main page (and in the floating window).
    if (MediaQuery.sizeOf(context).width >= desktopBreakpoint) return;
    _focusOpen = true;
    await Navigator.of(context).push(FocusScreen.route());
    _focusOpen = false;
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(focusProvider, (prev, next) {
      if (prev == null && next != null) _openFocusIfActive();
    });
    return LayoutBuilder(
      builder: (context, box) => box.maxWidth >= desktopBreakpoint
          ? const DesktopHome()
          : _mobile(context),
    );
  }

  Widget _mobile(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: _tab,
          children: const [
            TodayScreen(),
            InboxScreen(),
            ReflectionScreen(),
            MethodsScreen(),
          ],
        ),
      ),
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: MpColors.of(context).border)),
        ),
        child: NavigationBar(
          selectedIndex: _tab,
          onDestinationSelected: (i) => setState(() => _tab = i),
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.radio_button_unchecked),
              label: l.tabToday,
            ),
            NavigationDestination(
              icon: const Icon(Icons.inbox_outlined),
              label: l.tabInbox,
            ),
            NavigationDestination(
              icon: const Icon(Icons.nights_stay_outlined),
              label: l.tabReflection,
            ),
            NavigationDestination(
              icon: const Icon(Icons.menu_book_outlined),
              label: l.tabMethods,
            ),
          ],
        ),
      ),
    );
  }
}

/// Laptop width: tasks on the left, the Pomodoro timer in the middle,
/// reflection and the method library as tabs on the right. When a session
/// runs, the timer can also float in a small always-on-top window.
const double desktopBreakpoint = 1100;

class DesktopHome extends ConsumerStatefulWidget {
  const DesktopHome({super.key});

  @override
  ConsumerState<DesktopHome> createState() => _DesktopHomeState();
}

class _DesktopHomeState extends ConsumerState<DesktopHome> {
  @override
  void initState() {
    super.initState();
    final floating = ref.read(floatingTimerProvider);
    floating.frameSource = () {
      if (!mounted) return null;
      return floatingFrameFor(
        ref.read(focusProvider),
        ref.read(settingsProvider),
        ref.read(clockProvider)(),
        AppLocalizations.of(context),
      );
    };
    // Worker ticks keep running while the window is in the background, so
    // the session still ends (and the tone still rings) on time.
    floating.onTick = () => ref.read(focusProvider.notifier).tick();
    floating.onPauseToggle = (paused) {
      final n = ref.read(focusProvider.notifier);
      paused ? n.pause() : n.resume(AppLocalizations.of(context));
    };
    // Prepare early so the window can open instantly on the first click.
    if (floating.supported) floating.prepare();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = MpColors.of(context);
    final t = Theme.of(context).textTheme;
    ref.listen(focusProvider, (prev, next) {
      if (next == null) ref.read(floatingTimerProvider).close();
    });
    BoxDecoration side() => BoxDecoration(
      border: Border(right: BorderSide(color: c.border)),
    );
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: 64,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: c.border)),
              ),
              child: Row(
                children: [
                  const FocusDot(size: 32),
                  const SizedBox(width: 12),
                  Text(l.appName, style: t.titleMedium),
                  const SizedBox(width: 12),
                  Text(l.desktopTagline, style: t.bodySmall),
                  const Spacer(),
                  IconButton(
                    tooltip: l.settingsTitle,
                    icon: const Icon(Icons.tune),
                    onPressed: () =>
                        Navigator.of(context).push(SettingsScreen.route()),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    flex: 4,
                    child: DecoratedBox(
                      decoration: side(),
                      child: Column(
                        children: [
                          const Expanded(
                            flex: 5,
                            child: TodayScreen(compact: true),
                          ),
                          Divider(color: c.border),
                          const Expanded(flex: 6, child: InboxScreen()),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 5,
                    child: DecoratedBox(
                      decoration: side(),
                      child: const FocusPanel(),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: DefaultTabController(
                      length: 2,
                      child: Column(
                        children: [
                          TabBar(
                            labelColor: c.foreground,
                            unselectedLabelColor: MpColors.muted,
                            indicatorColor: c.foreground,
                            dividerColor: c.border,
                            tabs: [
                              Tab(text: l.sideReflection),
                              Tab(text: l.sideMethods),
                            ],
                          ),
                          const Expanded(
                            child: TabBarView(
                              children: [ReflectionScreen(), MethodsScreen()],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
