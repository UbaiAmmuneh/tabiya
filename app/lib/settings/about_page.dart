import 'package:material_ui/material_ui.dart';

import '../phone/web_page.dart';
import '../ui/theme.dart';
import 'settings_screen.dart';

/// The version in `pubspec.yaml`. A test keeps the two together.
const appVersion = '1.1.0';

/// Where the source of this version can be had. The licence asks for it before anyone else gets the app.
/// `tools/release-check.sh` says so for as long as nobody else can open it.
const sourceAddress = 'https://github.com/UbaiAmmuneh/tabiya';

/// The App Store wants both to be easy to reach from inside the app.
const privacyAddress = '$sourceAddress/blob/main/store/privacy.md';
const helpAddress = '$sourceAddress/blob/main/store/support.md';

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
              const SizedBox(height: 12),
              SelectableText(strings.sourceAt(sourceAddress), style: context.text.bodyLarge),
              const SizedBox(height: 12),
              Text(strings.versionNumber(appVersion), style: context.text.bodyMedium),
            ],
          ),
        ),
        _WebLink(strings.privacyPolicy, privacyAddress),
        _WebLink(strings.helpAndContact, helpAddress),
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

/// A page outside the app. Without a browser its address is shown, so that nobody is left with nothing.
class _WebLink extends StatelessWidget {
  const _WebLink(this.title, this.address);

  final String title;
  final String address;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 20),
    title: Text(title, style: context.text.bodyLarge),
    subtitle: Text(context.strings.opensInBrowser, style: context.text.bodyMedium),
    trailing: const Icon(Icons.open_in_new),
    onTap: () async {
      final messenger = ScaffoldMessenger.of(context);
      final message = context.strings.pageNotOpened(address);
      if (await openWebPage(address)) return;
      messenger.showSnackBar(SnackBar(content: Text(message)));
    },
  );
}
