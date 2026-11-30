import 'package:web/web.dart' as web;

/// True when Mempeng runs as a desktop wallpaper: either the page was opened
/// with `?wallpaper` (set this in Plash's website URL), or Plash tagged the
/// page's <html> with `is-plash-app`. The macOS Dock then covers the bottom
/// of the page, so the dashboard keeps that strip free.
bool get runningAsWallpaper =>
    Uri.base.queryParameters.containsKey('wallpaper') ||
    (web.document.documentElement?.classList.contains('is-plash-app') ??
        false);

/// Space kept free for the Dock, in logical pixels. `?dock=140` overrides it.
double get wallpaperBottomInset =>
    double.tryParse(Uri.base.queryParameters['dock'] ?? '') ?? 120;
