import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../data/providers.dart';
import '../phone/reminders.dart';
import '../ui/theme.dart';
import 'settings_screen.dart';

/// 19:00 or 7:00 pm, as the phone writes it.
String timeOfDay(BuildContext context, int minuteOfDay) =>
    MaterialLocalizations.of(context).formatTimeOfDay(
      TimeOfDay(hour: minuteOfDay ~/ 60, minute: minuteOfDay % 60),
      alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
    );

/// Whether and when the phone says that moves wait for review.
class RemindersPage extends ConsumerStatefulWidget {
  const RemindersPage({super.key});

  @override
  ConsumerState<RemindersPage> createState() => _RemindersPageState();
}

class _RemindersPageState extends ConsumerState<RemindersPage> {
  late final AppLifecycleListener _lifecycle;

  /// Whether the phone keeps them back.
  bool _isRefused = false;

  @override
  void initState() {
    super.initState();
    // The learner may come back from the phone's own settings.
    _lifecycle = AppLifecycleListener(onResume: _look);
    _look();
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  Future<void> _look() async {
    if (!(ref.read(settingsProvider).value?.reminds ?? false)) return;
    final areAllowed = await ref.read(remindersProvider).areAllowed;
    if (mounted) setState(() => _isRefused = !areAllowed);
  }

  Future<void> _switch(bool on) async {
    final write = ref.read(settingsWriterProvider);
    final reminders = ref.read(remindersProvider);
    final isRefused = on && !await reminders.ask();
    if (mounted) setState(() => _isRefused = isRefused);
    if (isRefused) return;
    await write.reminds(on: on);
    await reminders.plan();
  }

  Future<void> _changeTime(int now) async {
    final chosen = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: now ~/ 60, minute: now % 60),
    );
    if (chosen == null || !mounted) return;
    final reminders = ref.read(remindersProvider);
    await ref.read(settingsWriterProvider).remindsAt(chosen.hour * 60 + chosen.minute);
    await reminders.plan();
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final settings = ref.watch(settingsProvider).value ?? const AppSettings();
    return SettingsPage(
      title: strings.reminders,
      children: [
        SettingsSwitch(
          title: strings.remindMe,
          about: strings.remindMeAbout,
          value: settings.reminds,
          onChanged: _switch,
        ),
        if (settings.reminds)
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 20),
            title: Text(strings.remindAt, style: context.text.bodyLarge),
            subtitle: Text(timeOfDay(context, settings.remindsAt), style: context.text.bodyMedium),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _changeTime(settings.remindsAt),
          ),
        if (_isRefused)
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(strings.remindersRefused, style: context.text.bodyLarge),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: ref.read(remindersProvider).openSettings,
                  child: Text(strings.openPhoneSettings),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
