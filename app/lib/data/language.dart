import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/app_localizations.dart';
import 'providers.dart';

/// Every language of the app, as its own speakers call it.
const languageNames = {
  'en': 'English',
  'ar': 'العربية',
  'de': 'Deutsch',
  'es': 'Español',
  'fr': 'Français',
  'he': 'עברית',
  'hi': 'हिन्दी',
  'it': 'Italiano',
  'pt': 'Português',
  'ru': 'Русский',
  'tr': 'Türkçe',
};

/// The languages of the phone, the most wanted first.
class PhoneLanguages extends Notifier<List<Locale>> with WidgetsBindingObserver {
  @override
  List<Locale> build() {
    WidgetsBinding.instance.addObserver(this);
    ref.onDispose(() => WidgetsBinding.instance.removeObserver(this));
    return PlatformDispatcher.instance.locales;
  }

  @override
  void didChangeLocales(List<Locale>? locales) => state = PlatformDispatcher.instance.locales;
}

final phoneLanguagesProvider = NotifierProvider<PhoneLanguages, List<Locale>>(PhoneLanguages.new);

/// The first language of the phone that the app has too, or English.
Locale languageOfPhone(List<Locale> phone) {
  final ours = {for (final locale in Strings.supportedLocales) locale.languageCode: locale};
  return phone.map((locale) => ours[locale.languageCode]).nonNulls.firstOrNull ??
      const Locale('en');
}

/// The language of the app: the one that was [chosen], or the one of the [phone].
Locale languageFor(String? chosen, List<Locale> phone) =>
    Strings.supportedLocales.where((locale) => locale.languageCode == chosen).firstOrNull ??
    languageOfPhone(phone);

/// Null until the settings have been read.
final languageProvider = Provider<Locale?>((ref) {
  final phone = ref.watch(phoneLanguagesProvider);
  final settings = ref.watch(settingsProvider);
  // Someone whose settings cannot be read still has to be told so.
  if (!settings.hasValue && !settings.hasError) return null;
  return languageFor(settings.value?.language, phone);
});

/// The texts, for the few that are made outside a screen.
final stringsProvider = Provider<Strings>((ref) {
  final language = ref.watch(languageProvider);
  return lookupStrings(language ?? languageOfPhone(ref.watch(phoneLanguagesProvider)));
});
