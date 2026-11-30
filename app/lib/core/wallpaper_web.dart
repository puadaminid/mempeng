import 'package:web/web.dart' as web;

/// True when Mempeng runs as a desktop wallpaper in Plash (macOS), which
/// tags the page's <html> with `is-plash-app`. The Dock then covers the
/// bottom of the page, so the dashboard keeps that strip free.
bool get runningAsWallpaper =>
    web.document.documentElement?.classList.contains('is-plash-app') ?? false;
