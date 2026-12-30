import 'package:dartchess/dartchess.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:tabiya/data/database.dart';
import 'package:tabiya/data/providers.dart';
import 'package:tabiya/learn/step_runner.dart';
import 'package:tabiya/learn/step_screen.dart';
import 'package:tabiya/main.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../test/learn_support.dart' show expectBoardIsCurrent, wayToStars;
import '../test/support.dart' show answerFirstRun, emptyDatabase, tapText;

/// Goes through lessons on the real screen and looks at the board of every step. Once a step kept the
/// board of the one before.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('every step of a lesson shows its own board', (tester) async {
    final database = AppDatabase(courses: () async => const []);
    await emptyDatabase(database);
    await answerFirstRun(database);
    final container = ProviderContainer(overrides: [databaseProvider.overrideWithValue(database)]);
    // The lessons wait for the language, and the settings stand still while nobody listens. In the app
    // its first screen always does.
    final lessons = container.listen(lessonsProvider.future, (_, _) {});
    final groups = await lessons.read();
    final old = <String>[];
    for (final id in ['rules-board', 'rules-rook', 'first-skills-attacked']) {
      final group = groups.firstWhere((g) => g.lessons.any((l) => l.id == id));
      final lesson = group.lessons.firstWhere((l) => l.id == id);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: TabiyaApp(
            home: StepScreen(group: group, lesson: lesson),
          ),
        ),
      );
      for (final (i, step) in lesson.steps.indexed) {
        // Long enough for the page to slide in and the pieces to be read.
        await tester.pump(const Duration(milliseconds: 700));
        await tester.pump(const Duration(milliseconds: 700));
        if (id == 'rules-board' && i == 3) {
          debugPrint('SHOT 28-how-a-game-begins');
          await tester.pump(const Duration(milliseconds: 1500));
        }
        try {
          await expectBoardIsCurrent(tester);
        } on TestFailure {
          old.add('$id step ${i + 1}');
        }
        await _solve(tester, step);
        await tapText(tester, 'Continue');
      }
      await tester.pumpWidget(const SizedBox());
    }
    container.dispose();
    await tester.pump(const Duration(seconds: 1));
    await database.close();
    expect(old, isEmpty, reason: 'these steps showed an old board');
  }, timeout: const Timeout(Duration(minutes: 3)));
}

/// Answers a step without touching the board, which the other journeys do.
Future<void> _solve(WidgetTester tester, LessonStep step) async {
  final runner = tester.widget<StepBoard>(find.byType(StepBoard)).runner;
  switch (step) {
    case TapStep(:final squares):
      squares.squares.forEach(runner.tap);
    case DoStep(:final accepted):
      runner.play(Move.parse(accepted.first)!);
    case ChooseStep(:final options):
      (runner as ChooseRunner).choose(options.first);
    case CollectStep(:final piece):
      var from = piece;
      for (final to in wayToStars(step)) {
        runner.play(NormalMove(from: from, to: to));
        from = to;
      }
    case FindStep(:final line):
      for (var i = 0; i < line.length; i += 2) {
        runner.play(Move.parse(line[i])!);
        await tester.pump(const Duration(seconds: 1));
      }
    case SayStep() || PlayStep() || PuzzlesStep():
      break;
  }
  for (var i = 0; i < 40 && !runner.isDone; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  expect(runner.isDone, isTrue, reason: '${step.runtimeType}');
}
