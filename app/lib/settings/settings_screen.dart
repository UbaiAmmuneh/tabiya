import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../data/providers.dart';
import '../today/session.dart';
import '../ui/page_list.dart';
import '../ui/theme.dart';
import 'about_page.dart';
import 'data_page.dart';
import 'language_page.dart';
import 'learning_page.dart';
import 'look_page.dart';
import 'openings_page.dart';
import 'reminders_page.dart';
import 'sound_page.dart';

/// The topics that can be set, each with its present choice.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final settings = ref.watch(settingsProvider).value ?? const AppSettings();
    final look = settings.look;
    Widget topic(IconData icon, String title, String? now, Widget page) => ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      leading: Icon(icon, color: context.colors.ink),
      title: Text(title, style: context.text.titleMedium),
      subtitle: now == null ? null : Text(now, style: context.text.bodyMedium),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page)),
    );

    return SettingsPage(
      title: strings.settings,
      children: [
        topic(
          Icons.flag_outlined,
          strings.settingsLearning,
          strings.settingsLearningNow(switch (settings.goal) {
            Goal.all => strings.goalAll,
            Goal.openings => strings.goalOpenings,
            Goal.skills => strings.goalSkills,
          }, strings.minutesADay(settings.minutes)),
          const LearningPage(),
        ),
        topic(
          Icons.alt_route,
          strings.settingsOpenings,
          strings.settingsOpeningsNow(settings.chosen.length),
          const OpeningsPage(),
        ),
        topic(
          Icons.grid_on,
          strings.settingsLook,
          '${boardName(strings, look.board)}, ${piecesName(strings, look.pieces)}',
          const LookPage(),
        ),
        topic(
          Icons.language,
          strings.settingsLanguage,
          settings.language == null
              ? strings.languageOfPhone
              : languageNames[settings.language] ?? strings.languageOfPhone,
          const LanguagePage(),
        ),
        topic(
          Icons.volume_up_outlined,
          strings.settingsSound,
          strings.soundsNow('${look.hasSounds}', '${look.vibrates}'),
          const SoundPage(),
        ),
        topic(
          Icons.notifications_none,
          strings.reminders,
          strings.remindersNow('${settings.reminds}', timeOfDay(context, settings.remindsAt)),
          const RemindersPage(),
        ),
        topic(Icons.save_alt, strings.yourData, strings.yourDataNow, const DataPage()),
        topic(Icons.info_outline, strings.settingsAbout, null, const AboutPage()),
      ],
    );
  }
}

/// One topic of the settings.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key, required this.title, required this.children, this.top});

  final String title;

  /// Stays in sight above the choices.
  final Widget? top;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: SafeArea(
      child: Column(
        children: [
          ?top,
          Expanded(
            child: PageList(padding: const EdgeInsets.only(bottom: 24), children: children),
          ),
        ],
      ),
    ),
  );
}

/// Something that is on or off.
class SettingsSwitch extends StatelessWidget {
  const SettingsSwitch({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
    this.about,
  });

  final String title;
  final String? about;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => SwitchListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 20),
    title: Text(title, style: context.text.bodyLarge),
    subtitle: about == null ? null : Text(about!, style: context.text.bodyMedium),
    value: value,
    onChanged: onChanged,
  );
}
