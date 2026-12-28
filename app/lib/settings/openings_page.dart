import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/providers.dart';
import '../openings/openings_screen.dart' show familyName;
import '../ui/line_badge.dart';
import '../ui/theme.dart';
import 'settings_screen.dart';

/// The openings that new lines come from.
class OpeningsPage extends ConsumerWidget {
  const OpeningsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final courses = ref.watch(bundledCoursesProvider).value ?? const <Course>[];
    final chosen = ref.watch(settingsProvider.select((settings) => settings.value?.chosen));
    final write = ref.read(settingsWriterProvider);
    return SettingsPage(
      title: strings.settingsOpenings,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
          child: Text(strings.chooseOpeningsExplained, style: context.text.bodyMedium),
        ),
        for (final family in OpeningFamily.values)
          if (courses.where((course) => OpeningFamily.of(course) == family).toList()
              case final members when members.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 4),
              child: Semantics(
                header: true,
                child: Text(
                  familyName(strings, family, members.length),
                  style: context.text.titleMedium,
                ),
              ),
            ),
            for (final course in members)
              SwitchListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                secondary: LineBadge(LineStyle.of(course.id), size: 34),
                title: Text(course.title, style: context.text.bodyLarge),
                value: (chosen ?? AppSettings.starterOpenings).contains(course.id),
                onChanged: (on) => write.choose(course.id, isLearning: on),
              ),
          ],
      ],
    );
  }
}
