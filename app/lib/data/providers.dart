import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../engine/engine_hub.dart';
import 'database.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});

final schedulerProvider = Provider((ref) => MemoryScheduler());

final engineHubProvider = Provider((ref) {
  final hub = EngineHub();
  ref.onDispose(hub.close);
  return hub;
});

/// The time, replaceable in tests.
final clockProvider = Provider<DateTime Function()>((ref) => DateTime.now);

/// The current time, refreshed every minute so that moves falling due appear by themselves.
class Now extends Notifier<DateTime> {
  @override
  DateTime build() {
    final timer = Timer.periodic(const Duration(minutes: 1), (_) => refresh());
    ref.onDispose(timer.cancel);
    return ref.watch(clockProvider)();
  }

  /// Timers stop while the app is in the background, so this is also called when it returns.
  void refresh() => state = ref.read(clockProvider)();
}

final nowProvider = NotifierProvider<Now, DateTime>(Now.new);

/// Every bundled course, in the order the library shows them.
final coursesProvider = FutureProvider<List<Course>>((ref) async {
  final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
  final files = manifest.listAssets().where((a) => a.startsWith('assets/courses/')).toList()
    ..sort();
  final courses = <Course>[];
  for (final file in files) {
    final course = parseCourse(await rootBundle.loadString(file)).course;
    if (course != null) courses.add(course);
  }
  return courses;
});

final cardsProvider = StreamProvider((ref) => ref.watch(databaseProvider).watchCards());
final learnedProvider = StreamProvider((ref) => ref.watch(databaseProvider).watchLearned());

/// Line replays that cover every move due now.
final dueRunsProvider = Provider<List<ReviewRun>>((ref) {
  final courses = ref.watch(coursesProvider).value ?? const [];
  final cards = ref.watch(cardsProvider).value ?? const {};
  final now = ref.watch(nowProvider);
  return planReviews(courses, {
    for (final MapEntry(:key, :value) in cards.entries)
      if (value.isDue(now)) key,
  });
});
