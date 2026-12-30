import 'dart:io';

import 'package:chessground/chessground.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya/data/language.dart';
import 'package:tabiya/l10n/app_localizations.dart';
import 'package:tabiya/settings/about_page.dart';
import 'package:tabiya/ui/feel.dart';
import 'package:tabiya/ui/look.dart';

import 'support.dart';

const _topics = [
  'Learning',
  'Openings you learn',
  'Board and look',
  'Language',
  'Sound and input',
  'Reminders',
  'Your data',
  'About Tabiya',
];

void main() {
  setUpAll(loadFonts);
  tearDown(() => feel.follow(hasSounds: true, vibrates: true));

  Future<void> openTopic(WidgetTester tester, String topic) async {
    await tapText(tester, topic);
    await settle(tester);
  }

  testWidgets('the licences are listed, in the English of the app', (tester) async {
    final app = TestApp(courses: const []);
    await app.pump(tester);
    await tester.tap(find.byTooltip('Settings'));
    await settle(tester);
    await openTopic(tester, 'About Tabiya');
    await openTopic(tester, 'Licences and credits');
    expect(find.widgetWithText(AppBar, 'Licences'), findsOneWidget);
    expect(find.text('1.1.0'), findsOneWidget);
    await tester.pageBack();
    await settle(tester);
    expect(find.text('About Tabiya'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('the privacy policy and help open in the browser', (tester) async {
    final opened = <Object?>[];
    var hasBrowser = true;
    const screen = MethodChannel('tabiya/screen');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(screen, (call) async {
      if (call.method == 'openPage') opened.add(call.arguments);
      return hasBrowser;
    });
    addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(screen, null));
    final app = TestApp(courses: const []);
    await app.pump(tester);
    await tester.tap(find.byTooltip('Settings'));
    await settle(tester);
    await openTopic(tester, 'About Tabiya');
    await openTopic(tester, 'Privacy policy');
    await openTopic(tester, 'Help and contact');
    expect(opened, [privacyAddress, helpAddress]);
    // Both are files of this project, and what the browser shows is what is in it.
    for (final address in opened.cast<String>()) {
      expect(File('../${address.split('/main/').last}').existsSync(), isTrue, reason: address);
    }
    expect(find.byType(SnackBar), findsNothing);
    hasBrowser = false;
    await tapText(tester, 'Privacy policy');
    await tester.pump(const Duration(seconds: 1));
    expect(find.textContaining(privacyAddress), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('the app speaks the language that was chosen, and the one of the phone again', (
    tester,
  ) async {
    final app = TestApp();
    await app.pump(tester);
    await tester.tap(find.byTooltip('Settings'));
    await settle(tester);
    // The phone in tests is an English one.
    expect(find.text("The phone's language"), findsOneWidget);
    await openTopic(tester, 'Language');
    for (final name in languageNames.values) {
      expect(find.text(name, skipOffstage: false), findsAtLeast(1), reason: name);
    }
    final spanish = lookupStrings(const Locale('es'));
    await tapText(tester, 'Español');
    await settle(tester);
    expect(find.widgetWithText(AppBar, spanish.settingsLanguage), findsOneWidget);
    expect((await live(tester, app.database.readSettings))['language'], 'es');
    await tester.tap(find.byType(BackButton));
    await settle(tester);
    expect(find.text('Español'), findsOneWidget);
    await openTopic(tester, spanish.settingsLanguage);

    // Arabic is read from right to left, and the whole app turns with it.
    await tapText(tester, 'العربية');
    await settle(tester);
    expect(Directionality.of(tester.element(find.byType(AppBar))), TextDirection.rtl);

    await tapText(tester, lookupStrings(const Locale('ar')).languageOfPhone);
    await settle(tester);
    expect(find.widgetWithText(AppBar, 'Language'), findsOneWidget);
    await app.close(tester);
  });

  test('a language the app does not have falls back to the ones of the phone', () {
    const phone = [Locale('ja', 'JP'), Locale('fr', 'CA'), Locale('de')];
    expect(languageFor(null, phone).languageCode, 'fr');
    expect(languageFor('de', phone).languageCode, 'de');
    expect(languageFor('xx', phone).languageCode, 'fr');
    expect(languageFor(null, const [Locale('ja')]).languageCode, 'en');
  });

  testWidgets('a new look shows at once and stays', (tester) async {
    final app = TestApp();
    await app.pump(tester);
    await tester.tap(find.byTooltip('Settings'));
    await settle(tester);
    expect(find.text('Slate, Classic'), findsOneWidget);
    await openTopic(tester, 'Board and look');

    ChessboardSettings shown() => tester.widget<Chessboard>(find.byType(Chessboard)).settings;
    expect(shown().colorScheme.lightSquare, BoardColors.slate.light);
    await tapText(tester, 'Wood');
    await tapText(tester, 'Merida');
    await tapText(tester, 'At once');
    await tapText(tester, 'Dark');
    await tapText(tester, 'Letters and numbers on the board');
    await settle(tester);
    expect(shown().colorScheme.lightSquare, BoardColors.wood.light);
    expect(shown().pieceAssets, PieceSet.meridaAssets);
    expect(shown().animationDuration, Duration.zero);
    expect(shown().enableCoordinates, isFalse);
    expect(Theme.of(tester.element(find.byType(Chessboard))).brightness, Brightness.dark);

    final saved = Look.from(await live(tester, () => app.database.watchSettings().first));
    expect(
      saved,
      const Look(
        board: BoardColors.wood,
        pieces: PieceLook.merida,
        speed: MoveSpeed.still,
        showsCoordinates: false,
        theme: ThemeMode.dark,
      ),
    );
    await tester.pageBack();
    await settle(tester);
    expect(find.text('Wood, Merida'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('sounds and vibration stop when they are switched off', (tester) async {
    final heard = <Object?>[];
    final felt = <Object?>[];
    final messenger = tester.binding.defaultBinaryMessenger
      ..setMockMethodCallHandler(const MethodChannel('tabiya/sound'), (call) async {
        heard.add(call.arguments);
        return null;
      })
      ..setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'HapticFeedback.vibrate') felt.add(call.arguments);
        return null;
      });
    addTearDown(() => messenger.setMockMethodCallHandler(SystemChannels.platform, null));

    final app = TestApp();
    await app.pump(tester);
    await tester.tap(find.byTooltip('Settings'));
    await settle(tester);
    await openTopic(tester, 'Sound and input');
    await tapText(tester, 'Sounds');
    await tapText(tester, 'Vibration');
    await settle(tester);
    heard.clear();
    felt.clear();
    feel
      ..play(Sound.move)
      ..heavy();
    await settle(tester);
    expect(heard, isEmpty);
    expect(felt, isEmpty);
    await tapText(tester, 'Sounds');
    await tapText(tester, 'Vibration');
    await settle(tester);
    // Switching them on gives a sample of each.
    expect(heard, ['assets/sounds/move.wav']);
    expect(felt, ['HapticFeedbackType.lightImpact']);
    await app.close(tester);
  });

  test('every sound is in the app, short and small', () async {
    for (final sound in Sound.values) {
      final file = File('assets/sounds/${sound.name}.wav');
      expect(file.lengthSync(), inInclusiveRange(4000, 100000), reason: sound.name);
    }
  });

  test('the version the app shows is the one it is built with', () {
    final version = RegExp(
      r'^version: ([\d.]+)',
      multiLine: true,
    ).firstMatch(File('pubspec.yaml').readAsStringSync())![1];
    expect(appVersion, version);
  });

  for (final (name, size, scale) in trySizes) {
    testWidgets('every topic fits $name and is easy to tap and read', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final semantics = tester.ensureSemantics();
      final app = TestApp(courses: allCourses);
      await app.pump(tester, size: size);
      await tester.tap(find.byTooltip('Settings'));
      await settle(tester);
      Future<void> check(String what) async {
        expect(tester.takeException(), isNull, reason: what);
        await expectLater(tester, meetsGuideline(androidTapTargets), reason: what);
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline), reason: what);
        await expectLater(tester, meetsGuideline(textContrastGuideline), reason: what);
      }

      await check('settings');
      for (final topic in _topics) {
        await openTopic(tester, topic);
        await check(topic);
        await tester.drag(find.byType(ListView).last, const Offset(0, -500));
        await settle(tester);
        await check('$topic, further down');
        await tester.pageBack();
        await settle(tester);
      }
      semantics.dispose();
      await app.close(tester);
    });
  }
}
