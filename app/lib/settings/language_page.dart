import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../data/providers.dart';
import '../l10n/app_localizations.dart';
import '../phone/reminders.dart';
import '../ui/theme.dart';
import 'settings_screen.dart';

/// The language of every text: screens, lessons and openings.
class LanguagePage extends ConsumerWidget {
  const LanguagePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final chosen = ref.watch(settingsProvider).value?.language;
    final phone = languageOfPhone(ref.watch(phoneLanguagesProvider)).languageCode;
    final offered = {for (final locale in Strings.supportedLocales) locale.languageCode};

    Future<void> choose(String? code) async {
      await ref.read(settingsWriterProvider).language(code);
      // The phone holds reminders in the old language.
      await ref.read(remindersProvider).leave();
    }

    Widget option(String? code, String name, {String? about}) => RadioListTile<String?>(
      value: code,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      controlAffinity: ListTileControlAffinity.trailing,
      title: Text(name, style: context.text.bodyLarge),
      subtitle: about == null ? null : Text(about, style: context.text.bodyMedium),
    );

    return SettingsPage(
      title: strings.settingsLanguage,
      children: [
        RadioGroup<String?>(
          groupValue: chosen,
          onChanged: choose,
          child: Column(
            children: [
              option(null, strings.languageOfPhone, about: languageNames[phone]),
              for (final MapEntry(key: code, value: name) in languageNames.entries)
                if (offered.contains(code)) option(code, name),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
          child: Text(strings.languageMoves, style: context.text.bodyMedium),
        ),
      ],
    );
  }
}
