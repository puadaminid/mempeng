import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/theme.dart';
import '../../core/wallpaper_stub.dart'
    if (dart.library.js_interop) '../../core/wallpaper_web.dart';
import '../../data/db.dart';
import '../../domain/calendar_link.dart';
import '../../domain/rules.dart';
import '../../l10n/app_localizations.dart';
import '../../state/providers.dart';

/// Category names shown in the dropdown. They are the four Eisenhower
/// Matrix quadrants (a heuristic), named the way Amin asked.
String categoryLabel(AppLocalizations l, Quadrant? q) => switch (q) {
  Quadrant.doNow => l.catPriority,
  Quadrant.schedule => l.catScheduled,
  Quadrant.delegate => l.catDelegate,
  Quadrant.drop => l.catLater,
  null => l.catNone,
};

/// One note: only the title shows; tapping it reveals the sub title,
/// the schedule (for "Dijadwalkan") and the edit button. The category
/// dropdown sits on the right and is always one click away.
class NoteTile extends ConsumerStatefulWidget {
  const NoteTile({
    super.key,
    required this.task,
    this.leading,
    this.trailing,
    this.onPlan,
  });

  final Task task;

  /// E.g. the done checkbox on today's list.
  final Widget? leading;

  /// E.g. the frog pill on today's list, placed before the dropdown.
  final Widget? trailing;

  /// Opens the outcome / if-then plan (today's list only).
  final VoidCallback? onPlan;

  @override
  ConsumerState<NoteTile> createState() => _NoteTileState();
}

class _NoteTileState extends ConsumerState<NoteTile> {
  bool _open = false;

  Task get task => widget.task;

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final current = task.scheduledAt;
    final date = await showDatePicker(
      context: context,
      initialDate: current ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 5),
    );
    if (date == null) return;
    final keep = task.scheduleHasTime && current != null;
    final at = keep
        ? DateTime(
            date.year,
            date.month,
            date.day,
            current.hour,
            current.minute,
          )
        : date;
    await ref.read(dbProvider).setSchedule(task.id, at, hasTime: keep);
  }

  Future<void> _pickTime() async {
    final current = task.scheduledAt ?? DateTime.now();
    final time = await showTimePicker(
      context: context,
      initialTime: task.scheduleHasTime
          ? TimeOfDay.fromDateTime(current)
          : const TimeOfDay(hour: 9, minute: 0),
    );
    if (time == null) return;
    final at = DateTime(
      current.year,
      current.month,
      current.day,
      time.hour,
      time.minute,
    );
    await ref.read(dbProvider).setSchedule(task.id, at, hasTime: true);
  }

  Future<void> _setCategory(Quadrant? q) async {
    await ref.read(dbProvider).setCategory(task.id, q);
    if (q == Quadrant.schedule) {
      setState(() => _open = true);
      if (task.scheduledAt == null) await _pickDate();
    }
  }

  Future<void> _addToCalendar() async {
    final at = task.scheduledAt;
    if (at == null) return;
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    await launchUrl(
      googleCalendarLink(
        title: task.title,
        details: task.detail,
        at: at,
        hasTime: task.scheduleHasTime,
      ),
      webOnlyWindowName: '_blank',
    );
    messenger.showSnackBar(
      SnackBar(
        content: Text(l.noteCalendarHint),
        // As a Plash wallpaper the Dock covers the bottom of the screen.
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.fromLTRB(
          16,
          0,
          16,
          runningAsWallpaper ? wallpaperBottomInset : 16,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final c = MpColors.of(context);
    final done = task.status == 'done';
    final q = quadrantOf(task.important, task.urgent);
    final at = task.scheduledAt;
    final dateText = at == null
        ? null
        : DateFormat(
            task.scheduleHasTime ? 'EEE, d MMM y · HH:mm' : 'EEE, d MMM y',
            'id',
          ).format(at);

    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: c.border)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              ?widget.leading,
              Expanded(
                child: InkWell(
                  onTap: () => setState(() => _open = !_open),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: Text(
                      task.title,
                      style: TextStyle(
                        fontSize: 16,
                        decoration: done ? TextDecoration.lineThrough : null,
                        color: done ? MpColors.muted : null,
                      ),
                    ),
                  ),
                ),
              ),
              if (widget.trailing != null) ...[
                const SizedBox(width: 8),
                widget.trailing!,
              ],
              const SizedBox(width: 8),
              CategoryDropdown(value: q, onChanged: _setCategory),
            ],
          ),
          if (_open)
            Padding(
              padding: EdgeInsets.only(
                left: widget.leading == null ? 0 : 48,
                bottom: 12,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.detail ?? l.noteNoDetail,
                    style: task.detail == null
                        ? t.bodySmall?.copyWith(color: MpColors.muted)
                        : const TextStyle(fontSize: 14),
                  ),
                  if (task.outcome != null) ...[
                    const SizedBox(height: 4),
                    Text(task.outcome!, style: t.bodySmall),
                  ],
                  if (q == Quadrant.schedule) ...[
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        _SmallButton(
                          icon: Icons.event_outlined,
                          label: dateText ?? l.notePickDate,
                          onTap: _pickDate,
                        ),
                        if (at != null)
                          _SmallButton(
                            icon: Icons.schedule,
                            label: task.scheduleHasTime
                                ? l.noteRemoveTime
                                : l.noteAddTime,
                            onTap: task.scheduleHasTime
                                ? () => ref
                                      .read(dbProvider)
                                      .setSchedule(
                                        task.id,
                                        DateTime(at.year, at.month, at.day),
                                      )
                                : _pickTime,
                          ),
                        if (at != null)
                          _SmallButton(
                            icon: Icons.open_in_new,
                            label: l.noteAddToCalendar,
                            onTap: _addToCalendar,
                            strong: true,
                          ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      _SmallButton(
                        icon: Icons.edit_outlined,
                        label: l.noteEdit,
                        onTap: () => showNoteEditor(context, ref, task),
                      ),
                      if (widget.onPlan != null) ...[
                        const SizedBox(width: 8),
                        _SmallButton(
                          icon: Icons.flag_outlined,
                          label: l.notePlan,
                          onTap: widget.onPlan!,
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _SmallButton extends StatelessWidget {
  const _SmallButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.strong = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final c = MpColors.of(context);
    final fg = strong ? c.background : c.foreground;
    return Material(
      color: strong ? c.foreground : Colors.transparent,
      shape: StadiumBorder(
        side: BorderSide(color: strong ? c.foreground : c.border),
      ),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 14, color: fg),
              const SizedBox(width: 6),
              Text(label, style: TextStyle(fontSize: 12, color: fg)),
            ],
          ),
        ),
      ),
    );
  }
}

/// The category picker on the right of each note.
class CategoryDropdown extends StatelessWidget {
  const CategoryDropdown({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final Quadrant? value;
  final ValueChanged<Quadrant?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = MpColors.of(context);
    final filled = value == Quadrant.doNow;
    final fg = filled
        ? c.background
        : (value == null ? MpColors.muted : c.foreground);
    return PopupMenuButton<int>(
      tooltip: l.noteCategory,
      // -1 clears; otherwise the quadrant index.
      onSelected: (i) => onChanged(i < 0 ? null : Quadrant.values[i]),
      itemBuilder: (_) => [
        for (final q in Quadrant.values)
          CheckedPopupMenuItem(
            value: q.index,
            checked: q == value,
            child: Text(categoryLabel(l, q)),
          ),
        const PopupMenuDivider(),
        PopupMenuItem(value: -1, child: Text(l.catClear)),
      ],
      child: Container(
        constraints: const BoxConstraints(minWidth: 112),
        padding: const EdgeInsets.fromLTRB(10, 4, 4, 4),
        decoration: BoxDecoration(
          color: filled ? c.foreground : null,
          border: Border.all(color: value == null ? c.border : c.foreground),
          borderRadius: BorderRadius.circular(99),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              categoryLabel(l, value),
              style: TextStyle(fontSize: 12, color: fg),
            ),
            Icon(Icons.arrow_drop_down, size: 18, color: fg),
          ],
        ),
      ),
    );
  }
}

/// Dialog to edit a note's title and sub title.
Future<void> showNoteEditor(BuildContext context, WidgetRef ref, Task task) {
  final l = AppLocalizations.of(context);
  final title = TextEditingController(text: task.title);
  final detail = TextEditingController(text: task.detail ?? '');
  Future<void> save(BuildContext dialog) async {
    if (title.text.trim().isEmpty) return;
    await ref
        .read(dbProvider)
        .editNote(task.id, title: title.text, detail: detail.text);
    if (dialog.mounted) Navigator.of(dialog).pop();
  }

  return showDialog<void>(
    context: context,
    builder: (dialog) => AlertDialog(
      title: Text(l.noteEdit),
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: title,
              autofocus: true,
              decoration: InputDecoration(labelText: l.noteTitleLabel),
              onSubmitted: (_) => save(dialog),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: detail,
              minLines: 2,
              maxLines: 5,
              decoration: InputDecoration(labelText: l.noteDetailLabel),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialog).pop(),
          child: Text(l.noteCancel),
        ),
        FilledButton(onPressed: () => save(dialog), child: Text(l.noteSave)),
      ],
    ),
  );
}
