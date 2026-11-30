import 'package:material_ui/material_ui.dart';
import 'package:web/web.dart' as web;

/// Laptop: Google's own calendar page inside the card. Nothing passes
/// through Mempeng; the browser loads it straight from Google.
/// Google's embed has no dark theme, so in dark mode the frame is inverted
/// (hue-rotate keeps event colours close to the originals).
Widget calendarEmbed(Uri url, {bool dark = false}) => HtmlElementView.fromTagName(
  key: ValueKey('${url.toString()}|$dark'),
  tagName: 'iframe',
  onElementCreated: (Object e) {
    final f = e as web.HTMLIFrameElement;
    f.src = url.toString();
    f.style
      ..border = '0'
      ..width = '100%'
      ..height = '100%'
      ..filter = dark ? 'invert(1) hue-rotate(180deg)' : '';
  },
);
const bool calendarEmbedSupported = true;
