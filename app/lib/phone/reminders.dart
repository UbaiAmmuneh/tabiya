import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/providers.dart';
import '../l10n/app_localizations.dart';

const _channel = MethodChannel('tabiya/reminders');

/// Notifications that tell the learner of moves waiting for review.
///
/// The phone is given the next two weeks at once, whenever the app is left. It shows them without
/// waking the app, and somebody who does not come back hears no more after that.
class Reminders {
  const Reminders(this._ref);

  final Ref _ref;

  /// Asks for permission, the first time with the phone's own question. False when it was refused.
  Future<bool> ask() async => await _channel.invokeMethod<bool>('ask', _group) ?? false;

  /// Whether the phone would show them.
  Future<bool> get areAllowed async => await _channel.invokeMethod<bool>('areAllowed') ?? false;

  /// Opens the phone's own settings for this app.
  Future<void> openSettings() => _channel.invokeMethod('openSettings');

  /// Gives the phone the reminders to come, in place of the ones it had.
  Future<void> plan() async {
    // What was changed a moment ago is in the database, but not on the screens yet.
    final database = _ref.read(databaseProvider);
    final settings = AppSettings.from(await database.readSettings());
    final phone = _ref.read(phoneLanguagesProvider);
    final strings = lookupStrings(languageFor(settings.language, phone));
    if (!settings.reminds) return _hand(const [], strings);
    final cards = await database.readCards();
    final courses = _ref.read(coursesProvider).value;
    // Not read yet, so nothing can have been learned since the last time.
    if (courses == null) return;
    await _hand(
      reviewReminders(
        reviewTimes(courses, cards),
        _ref.read(clockProvider)(),
        minuteOfDay: settings.remindsAt,
      ),
      strings,
    );
  }

  /// A copy may say that reminders are wanted on a device that was never asked. Without its yes they are
  /// switched off, so that nobody waits for them.
  Future<void> afterRestore() async {
    final settings = AppSettings.from(await _ref.read(databaseProvider).readSettings());
    if (settings.reminds && !await ask()) {
      await _ref.read(settingsWriterProvider).reminds(on: false);
    }
    await plan();
  }

  /// Plans them again when the app is left, for those who want them.
  Future<void> leave() async {
    if (!(_ref.read(settingsProvider).value?.reminds ?? false)) return;
    try {
      await plan();
    } on Object {
      // The ones from the last time stay, and nobody is there to be told.
    }
  }

  Future<void> _hand(List<({DateTime at, int due})> reminders, Strings strings) =>
      _channel.invokeMethod('plan', {
        'group': strings.reminders,
        'reminders': [
          for (final (n, (:at, :due)) in reminders.indexed)
            {
              // The time on the clock, wherever the phone is by then.
              'at': [at.year, at.month, at.day, at.hour, at.minute],
              'title': strings.reminderTitle(due),
              'text': n == reminders.length - 1
                  ? strings.reminderLast
                  : strings.reminderText((due * 9 / 60).ceil()),
            },
        ],
      });

  /// What the phone's settings call them.
  String get _group => _ref.read(stringsProvider).reminders;
}

final remindersProvider = Provider(Reminders.new);
