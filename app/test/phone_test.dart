import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'support.dart';

/// A phone that says yes or no, and keeps what it is given.
class _Phone {
  _Phone(WidgetTester tester) {
    final messenger = tester.binding.defaultBinaryMessenger
      ..setMockMethodCallHandler(const MethodChannel('tabiya/reminders'), (call) async {
        switch (call.method) {
          case 'ask':
            asked++;
            return allows;
          case 'areAllowed':
            return allows;
          case 'plan':
            planned = [
              for (final reminder in (call.arguments as Map)['reminders'] as List)
                (reminder as Map).cast<String, Object?>(),
            ];
          case 'openSettings':
            openedSettings = true;
        }
        return null;
      })
      ..setMockMethodCallHandler(const MethodChannel('tabiya/documents'), (call) async {
        if (call.method == 'keep') {
          final path = call.arguments as String;
          if (!keeps) return null;
          kept = File(path).readAsBytesSync();
          return true;
        }
        if (chosen == null) return null;
        if (chosen!.isEmpty) throw PlatformException(code: 'other');
        folder = (call.arguments as Map)['folder'] as String;
        return (File('$folder/chosen.db')..writeAsBytesSync(chosen!)).path;
      });
    addTearDown(() {
      for (final name in ['tabiya/reminders', 'tabiya/documents']) {
        messenger.setMockMethodCallHandler(MethodChannel(name), null);
      }
    });
  }

  bool allows = true;
  int asked = 0;
  bool openedSettings = false;
  List<Map<String, Object?>>? planned;

  bool keeps = true;
  Uint8List? kept;

  /// Where the chosen file was put.
  String? folder;

  /// Empty for a file that is no database.
  Uint8List? chosen;
}

void main() {
  setUpAll(() async {
    await loadFonts();
    await loadIcons();
  });

  Future<void> picture(WidgetTester tester, String name) =>
      expectLater(find.byType(WidgetsApp), matchesGoldenFile('screens/$name.png'));

  Future<void> openTopic(WidgetTester tester, String topic) async {
    await tester.tap(find.byTooltip('Settings'));
    await settle(tester);
    await tapText(tester, topic);
    await settle(tester);
  }

  /// Files and the database work in real time.
  Future<void> waitFor(WidgetTester tester, Finder what) async {
    for (var i = 0; i < 100 && what.evaluate().isEmpty; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(what, findsOneWidget);
  }

  Future<void> learn(TestApp app, Chapter chapter) async {
    await app.database.markLearned(chapter.id, app.now);
    for (final move in chapter.learnerMoves) {
      await app.database.record(
        MemoryScheduler(fuzz: false),
        cardId: move.card,
        courseId: italian.id,
        answer: const Answer(wrongTries: 0, usedHint: false, took: Duration(seconds: 4)),
        now: app.now,
      );
    }
  }

  /// The learner turns to another app and comes back.
  Future<void> leave(WidgetTester tester) async {
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await live(tester, () async => Future<void>.delayed(const Duration(milliseconds: 50)));
    for (final state in [
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await settle(tester);
  }

  testWidgets('reminders are off until asked for, and name what Today will ask', (tester) async {
    final phone = _Phone(tester);
    final app = TestApp();
    await live(tester, () => learn(app, italian.chapters.first));
    await app.pump(tester);
    await leave(tester);
    expect(phone.planned, isNull);
    await openTopic(tester, 'Reminders');
    expect(phone.asked, 0);
    expect(find.text('Around what time'), findsNothing);
    await tapText(tester, 'Remind me to review');
    await settle(tester);
    expect(phone.asked, 1);
    expect(find.text('7:00 PM'), findsOneWidget);
    expect(phone.planned, isNotEmpty);
    final first = phone.planned!.first;
    final [year, month, day, hour, minute] = (first['at']! as List).cast<int>();
    expect((hour, minute), (19, 0));
    expect(phone.planned!.last['text'], 'This is the last reminder until you open Tabiya again.');

    // On that evening Today asks for as many moves as the notification said.
    await tester.pageBack();
    await settle(tester);
    expect(find.text('Around 7:00 PM'), findsOneWidget);
    await tester.pageBack();
    await settle(tester);
    app.now = DateTime(year, month, day, hour, minute);
    await tester.pump(const Duration(minutes: 1));
    await settle(tester);
    final count = RegExp(r'\d+').firstMatch(first['title']! as String)![0];
    expect(find.text('Review $count moves'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('reminders follow what was learned, and stop when they are switched off', (
    tester,
  ) async {
    final phone = _Phone(tester);
    final app = TestApp();
    await app.pump(tester);
    await openTopic(tester, 'Reminders');
    await tapText(tester, 'Remind me to review');
    await settle(tester);
    // Nothing was learned, so nothing waits.
    expect(phone.planned, isEmpty);
    await live(tester, () => learn(app, italian.chapters.first));
    await leave(tester);
    expect(phone.planned, hasLength(greaterThan(5)));

    await tapText(tester, 'Around what time');
    await settle(tester);
    await tester.tap(find.byTooltip('Switch to text input mode'));
    await settle(tester);
    await tester.enterText(find.byType(TextField).first, '8');
    await tester.enterText(find.byType(TextField).last, '15');
    await tester.tap(find.text('AM'));
    await tester.tap(find.text('OK'));
    await settle(tester);
    expect(find.text('8:15 AM'), findsOneWidget);
    expect((phone.planned!.first['at']! as List).skip(3), [8, 15]);

    await tapText(tester, 'Remind me to review');
    await settle(tester);
    expect(phone.planned, isEmpty);
    await tester.pageBack();
    await settle(tester);
    expect(find.text('Off'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('a phone that refuses is said so, until its settings change', (tester) async {
    final phone = _Phone(tester)..allows = false;
    final app = TestApp();
    await app.pump(tester);
    await openTopic(tester, 'Reminders');
    await tapText(tester, 'Remind me to review');
    await settle(tester);
    expect(tester.widget<Switch>(find.byType(Switch)).value, isFalse);
    expect(find.textContaining('does not let Tabiya'), findsOneWidget);
    await tapText(tester, "Open the device's settings");
    expect(phone.openedSettings, isTrue);
    phone.allows = true;
    await tapText(tester, 'Remind me to review');
    await settle(tester);
    expect(find.textContaining('does not let Tabiya'), findsNothing);

    // Taken away again while the app was in the background, and given back.
    phone.allows = false;
    await leave(tester);
    expect(find.textContaining('does not let Tabiya'), findsOneWidget);
    phone.allows = true;
    await leave(tester);
    expect(find.textContaining('does not let Tabiya'), findsNothing);
    await app.close(tester);
  });

  testWidgets('a copy can be saved and brought back', (tester) async {
    final phone = _Phone(tester);
    final app = TestApp();
    await live(tester, () => learn(app, italian.chapters.first));
    await app.pump(tester);
    await openTopic(tester, 'Your data');
    await tapText(tester, 'Save a copy');
    await waitFor(tester, find.text('Your copy is saved.'));
    await tester.pump(const Duration(seconds: 5));
    await settle(tester);

    await live(tester, () => learn(app, italian.chapters.last));
    phone.chosen = phone.kept;
    await tapText(tester, 'Bring back a copy');
    await waitFor(tester, find.text('Bring back this copy?'));
    expect(
      find.text('It holds 1 line, 0 lessons, 0 solved puzzles and 0 finished games.'),
      findsOneWidget,
    );
    expect(find.text('Last practice: January 4, 2027.'), findsOneWidget);
    // Whoever thinks better of it keeps what they have.
    await tester.tap(find.text('Cancel'));
    await settle(tester);
    expect(await live(tester, () => app.database.watchLearned().first), hasLength(2));

    await tapText(tester, 'Bring back a copy');
    await waitFor(tester, find.text('Bring back this copy?'));
    await tester.tap(find.text('Bring it back'));
    await waitFor(tester, find.text('Your copy is back.'));
    expect(await live(tester, () => app.database.watchLearned().first), hasLength(1));
    await app.close(tester);
  });

  testWidgets('a copy on a new device asks for the reminders it wants', (tester) async {
    final phone = _Phone(tester);
    final app = TestApp();
    await live(tester, () => learn(app, italian.chapters.first));
    await live(tester, () => app.database.saveSetting('reminds', 'true'));
    await app.pump(tester);
    await openTopic(tester, 'Your data');
    await tapText(tester, 'Save a copy');
    await waitFor(tester, find.text('Your copy is saved.'));
    expect(phone.asked, 0);
    Future<void> bringBack() async {
      await tester.pump(const Duration(seconds: 5));
      await settle(tester);
      phone
        ..chosen = phone.kept
        ..planned = null;
      await tapText(tester, 'Bring back a copy');
      await waitFor(tester, find.text('Bring back this copy?'));
      await tester.tap(find.text('Bring it back'));
      await waitFor(tester, find.text('Your copy is back.'));
    }

    await bringBack();
    expect(phone.asked, 1);
    expect(phone.planned, isNotEmpty);
    expect(phone.planned!.last['text'], contains('last reminder'));
    expect(phone.planned!.where((r) => '${r['text']}'.contains('last')), hasLength(1));
    // Nothing is left that takes up room.
    expect(Directory(phone.folder!).existsSync(), isFalse);

    phone.allows = false;
    await bringBack();
    expect(phone.asked, 2);
    expect(phone.planned, isEmpty);
    await tester.pageBack();
    await settle(tester);
    expect(find.text('Off'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('a file that is no copy is refused in plain words', (tester) async {
    final phone = _Phone(tester);
    final app = TestApp();
    await app.pump(tester);
    await openTopic(tester, 'Your data');
    await tapText(tester, 'Save a copy');
    await waitFor(tester, find.text('Your copy is saved.'));
    await tester.pump(const Duration(seconds: 5));
    await settle(tester);
    phone.chosen = Uint8List(0);
    await tapText(tester, 'Bring back a copy');
    await waitFor(tester, find.text('This file is not a copy from Tabiya.'));
    await tester.pump(const Duration(seconds: 5));
    await settle(tester);
    phone.chosen = phone.kept!.sublist(0, phone.kept!.length ~/ 2);
    await tapText(tester, 'Bring back a copy');
    await waitFor(tester, find.textContaining('This copy is damaged'));
    await tester.pump(const Duration(seconds: 5));
    await settle(tester);
    // Closing a dialog is no failure.
    phone
      ..chosen = null
      ..keeps = false;
    await tapText(tester, 'Bring back a copy');
    await tapText(tester, 'Save a copy');
    await settle(tester);
    expect(find.byType(SnackBar), findsNothing);
    await app.close(tester);
  });

  testWidgets('pictures', (tester) async {
    final phone = _Phone(tester);
    final app = TestApp();
    await live(tester, () => learn(app, italian.chapters.first));
    await app.pump(tester);
    await openTopic(tester, 'Reminders');
    await tapText(tester, 'Remind me to review');
    phone.allows = false;
    await leave(tester);
    await picture(tester, 'reminders');
    await tester.pageBack();
    await settle(tester);
    await tapText(tester, 'Your data');
    await settle(tester);
    await tapText(tester, 'Save a copy');
    await waitFor(tester, find.text('Your copy is saved.'));
    phone.chosen = phone.kept;
    await tester.pump(const Duration(seconds: 5));
    await settle(tester);
    await tapText(tester, 'Bring back a copy');
    await waitFor(tester, find.text('Bring back this copy?'));
    await settle(tester);
    await picture(tester, 'bring_back');
    await app.close(tester);
  });
}
