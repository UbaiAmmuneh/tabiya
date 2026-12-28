import 'package:material_ui/material_ui.dart';

import '../ui/theme.dart';
import 'settings_screen.dart';

/// The version in `pubspec.yaml`. A test keeps the two together.
const appVersion = '0.1.0';

/// Where the source of this version can be had. The licence asks for it before anyone else gets the app.
/// `tools/release-check.sh` says so for as long as it is missing.
const String? sourceAddress = null;

/// What the app is, what it does with what it knows, and who made its parts.
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    return SettingsPage(
      title: strings.settingsAbout,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(strings.aboutText, style: context.text.bodyLarge),
              const SizedBox(height: 12),
              Text(strings.aboutFree, style: context.text.bodyLarge),
              if (sourceAddress != null) ...[
                const SizedBox(height: 12),
                SelectableText(strings.sourceAt(sourceAddress!), style: context.text.bodyLarge),
              ],
              const SizedBox(height: 12),
              Text(strings.versionNumber(appVersion), style: context.text.bodyMedium),
            ],
          ),
        ),
        ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 20),
          title: Text(strings.licences, style: context.text.bodyLarge),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (context) {
                const page = LicensePage(applicationName: 'Tabiya', applicationVersion: appVersion);
                // Its own words are American, unless it is told otherwise.
                return Localizations.localeOf(context).languageCode == 'en'
                    ? Localizations.override(
                        context: context,
                        locale: const Locale('en', 'GB'),
                        child: page,
                      )
                    : page;
              },
            ),
          ),
        ),
      ],
    );
  }
}
