import 'package:material_ui/material_ui.dart';
import 'package:web/web.dart' as web;

/// Laptop: Google's own calendar page inside the card. Nothing passes
/// through Mempeng; the browser loads it straight from Google.
Widget calendarEmbed(Uri url) => HtmlElementView.fromTagName(
  key: ValueKey(url.toString()),
  tagName: 'iframe',
  onElementCreated: (Object e) {
    final f = e as web.HTMLIFrameElement;
    f.src = url.toString();
    f.style
      ..border = '0'
      ..width = '100%'
      ..height = '100%';
  },
);
const bool calendarEmbedSupported = true;
