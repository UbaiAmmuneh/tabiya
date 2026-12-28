import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../learn/learning_store.dart';
import '../learn/puzzle_screen.dart';

/// Lets the learner solve a dozen puzzles to find their level. Null when they leave before the end.
Future<Placement?> openLevelTest(BuildContext context, Experience experience) async {
  final test = Placement(experience);
  await Navigator.of(context).push(
    MaterialPageRoute<bool>(
      builder: (_) => PuzzleScreen(mode: PuzzleMode.placement, placement: test),
    ),
  );
  // However the result was closed, what the test found counts.
  return test.isDone ? test : null;
}
