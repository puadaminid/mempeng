import 'package:material_ui/material_ui.dart';

/// Design tokens from docs/desain.md. Black and white only; grey is for
/// status and separators. No accent colours.
class MpColors {
  const MpColors._(this.background, this.foreground, this.border, this.surface);
  final Color background;
  final Color foreground;
  final Color border;
  final Color surface;
  static const Color muted = Color(0xFF8A8A8A);

  static const light = MpColors._(
    Color(0xFFFFFFFF),
    Color(0xFF000000),
    Color(0xFFE6E6E6),
    Color(0xFFF5F5F5),
  );
  static const dark = MpColors._(
    Color(0xFF000000),
    Color(0xFFFFFFFF),
    Color(0xFF262626),
    Color(0xFF121212),
  );

  static MpColors of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? dark : light;
}

ThemeData buildTheme(Brightness b) {
  final c = b == Brightness.dark ? MpColors.dark : MpColors.light;
  final scheme = ColorScheme(
    brightness: b,
    primary: c.foreground,
    onPrimary: c.background,
    secondary: c.foreground,
    onSecondary: c.background,
    error: c.foreground,
    onError: c.background,
    surface: c.background,
    onSurface: c.foreground,
    surfaceContainerHighest: c.surface,
    surfaceContainerHigh: c.surface,
    surfaceContainer: c.surface,
    surfaceContainerLow: c.surface,
    outline: c.border,
    outlineVariant: c.border,
    onSurfaceVariant: MpColors.muted,
  );
  final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(12));
  const pad = EdgeInsets.symmetric(horizontal: 16, vertical: 16);
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: c.background,
    splashFactory: NoSplash.splashFactory,
    dividerTheme: DividerThemeData(color: c.border, thickness: 1, space: 1),
    appBarTheme: AppBarTheme(
      backgroundColor: c.background,
      foregroundColor: c.foreground,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
    ),
    textTheme: const TextTheme(
      headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
      titleMedium: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
      bodyLarge: TextStyle(fontSize: 16),
      bodyMedium: TextStyle(fontSize: 15),
      bodySmall: TextStyle(fontSize: 13, color: MpColors.muted),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: c.foreground,
        foregroundColor: c.background,
        minimumSize: const Size.fromHeight(52),
        padding: pad,
        shape: shape,
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: c.foreground,
        side: BorderSide(color: c.foreground),
        minimumSize: const Size.fromHeight(52),
        padding: pad,
        shape: shape,
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: c.foreground),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: c.surface,
      hintStyle: const TextStyle(color: MpColors.muted),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: c.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: c.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: c.foreground),
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      shape: const CircleBorder(),
      side: BorderSide(color: c.foreground, width: 1.5),
      fillColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected)
            ? c.foreground
            : Colors.transparent,
      ),
      checkColor: WidgetStatePropertyAll(c.background),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? c.background : MpColors.muted,
      ),
      trackColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? c.foreground : c.border,
      ),
      trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: c.background,
      indicatorColor: Colors.transparent,
      elevation: 0,
      height: 64,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (s) => TextStyle(
          fontSize: 12,
          fontWeight: s.contains(WidgetState.selected)
              ? FontWeight.w600
              : FontWeight.w400,
          color: s.contains(WidgetState.selected)
              ? c.foreground
              : MpColors.muted,
        ),
      ),
      iconTheme: WidgetStateProperty.resolveWith(
        (s) => IconThemeData(
          color: s.contains(WidgetState.selected)
              ? c.foreground
              : MpColors.muted,
        ),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: c.foreground,
      contentTextStyle: TextStyle(color: c.background),
      actionTextColor: c.background,
      behavior: SnackBarBehavior.floating,
    ),
    bottomSheetTheme: BottomSheetThemeData(backgroundColor: c.background),
  );
}
