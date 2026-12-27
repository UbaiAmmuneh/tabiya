import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tabiya/data/database.dart';
import 'package:tabiya/data/providers.dart';
import 'package:tabiya/main.dart';
import 'package:tabiya_core/tabiya_core.dart';

/// Loads the real font, so that text takes the space it takes on a phone.
Future<void> loadFonts() async {
  final loader = FontLoader('Barlow');
  for (final weight in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
    final bytes = File('assets/fonts/Barlow-$weight.ttf').readAsBytesSync();
    loader.addFont(Future.value(ByteData.sublistView(bytes)));
  }
  await loader.load();
}

/// Loads the icon font from the Flutter SDK, for pictures of whole screens.
Future<void> loadIcons() async {
  final root = Platform.environment['FLUTTER_ROOT']!;
  final bytes = File('$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf')
      .readAsBytesSync();
  await (FontLoader('MaterialIcons')..addFont(Future.value(ByteData.sublistView(bytes)))).load();
}

final italian = parseCourse(File('assets/courses/italian-game.pgn').readAsStringSync()).course!;

class TestApp {
  TestApp({DateTime? start}) : now = start ?? DateTime(2027, 1, 4, 9) {
    // Every test has its own database in memory, so they cannot disturb each other.
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  }

  final database = AppDatabase(NativeDatabase.memory());
  DateTime now;

  Future<void> pump(
    WidgetTester tester, {
    Size size = const Size(390, 844),
    TextDirection? direction,
  }) async {
    tester.view
      ..physicalSize = size * 3
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(database),
          clockProvider.overrideWithValue(() => now),
          coursesProvider.overrideWith((ref) => [italian]),
          schedulerProvider.overrideWithValue(MemoryScheduler(fuzz: false)),
        ],
        child: TabiyaApp(direction: direction),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
  }

  /// Ends the app and lets drift's stream timers finish.
  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    await database.close();
  }
}
