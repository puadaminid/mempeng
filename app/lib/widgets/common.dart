import 'package:material_ui/material_ui.dart';

import '../core/theme.dart';

/// The logo: a black dot in a light grey circle, the single point of focus.
class FocusDot extends StatelessWidget {
  const FocusDot({super.key, this.size = 40});
  final double size;

  @override
  Widget build(BuildContext context) {
    final c = MpColors.of(context);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: c.surface),
      alignment: Alignment.center,
      child: Container(
        width: size * 0.42,
        height: size * 0.42,
        decoration: BoxDecoration(shape: BoxShape.circle, color: c.foreground),
      ),
    );
  }
}

/// A small outlined pill. `filled` inverts it for emphasis (e.g. frog).
class Pill extends StatelessWidget {
  const Pill(this.label, {super.key, this.filled = false});
  final String label;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final c = MpColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: filled ? c.foreground : null,
        border: Border.all(color: c.foreground),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          color: filled ? c.background : c.foreground,
        ),
      ),
    );
  }
}

class SurfaceCard extends StatelessWidget {
  const SurfaceCard({super.key, required this.child, this.padding = 16});
  final Widget child;
  final double padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: MpColors.of(context).surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.title, this.body});
  final String title;
  final String? body;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Column(
        children: [
          const FocusDot(size: 48),
          const SizedBox(height: 16),
          Text(title, style: t.titleMedium, textAlign: TextAlign.center),
          if (body != null) ...[
            const SizedBox(height: 8),
            Text(body!, style: t.bodySmall, textAlign: TextAlign.center),
          ],
        ],
      ),
    );
  }
}

/// Keeps pushed pages readable on a wide laptop window.
class NarrowPage extends StatelessWidget {
  const NarrowPage({super.key, required this.child, this.maxWidth = 720});
  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: child,
    ),
  );
}
