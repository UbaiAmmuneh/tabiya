import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../data/providers.dart';
import 'line_button.dart';
import 'passage.dart';
import 'theme.dart';

/// Fills the screen when saved progress or the lessons cannot be read, and tries again.
class Trouble extends ConsumerWidget {
  const Trouble({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Passage(title: strings.cannotRead, body: strings.cannotReadExplained),
                const SizedBox(height: 20),
                LineButton(
                  label: strings.askAgain,
                  onPressed: () => ref
                    ..invalidate(databaseProvider)
                    ..invalidate(bundledCoursesProvider)
                    ..invalidate(lessonsProvider),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
