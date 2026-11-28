import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/theme.dart';
import 'features/focus/focus_screen.dart';
import 'features/inbox/inbox_screen.dart';
import 'features/methods/methods_screen.dart';
import 'features/reflection/reflection_screen.dart';
import 'features/today/today_screen.dart';
import 'l10n/app_localizations.dart';
import 'state/focus_controller.dart';
import 'state/providers.dart';
import 'widgets/common.dart';

class MempengApp extends StatelessWidget {
  const MempengApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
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

/// Laptop width: every feature side by side on one page, in the order of
/// the day (plan → capture and sort → reflect), with the method library
/// alongside.
const double desktopBreakpoint = 1100;

class DesktopHome extends StatelessWidget {
  const DesktopHome({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = MpColors.of(context);
    final t = Theme.of(context).textTheme;
    Widget panel(Widget child, {int flex = 1}) => Expanded(
      flex: flex,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(right: BorderSide(color: c.border)),
        ),
        child: child,
      ),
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
                ],
              ),
            ),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  panel(const TodayScreen(), flex: 5),
                  panel(const InboxScreen(), flex: 5),
                  panel(const ReflectionScreen(), flex: 4),
                  Expanded(flex: 4, child: const MethodsScreen()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
