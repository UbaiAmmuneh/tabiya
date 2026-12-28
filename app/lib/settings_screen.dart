import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'data/providers.dart';
import 'first_run/level_test.dart';
import 'today/session.dart';
import 'ui/choices.dart';
import 'ui/line_badge.dart';
import 'ui/theme.dart';

/// What to learn, how well to remember it, and who made the parts this app is built from.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final settings = ref.watch(settingsProvider).value ?? const AppSettings();
    final courses = ref.watch(bundledCoursesProvider).value ?? const [];
    final write = ref.read(settingsWriterProvider);
    Widget heading(String title, String explained) => Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: context.text.titleLarge),
          const SizedBox(height: 4),
          Text(explained, style: context.text.bodyMedium),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text(strings.settings)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Choices<Goal>(
                    title: strings.whatDoYouWant,
                    options: {
                      Goal.all: strings.goalAll,
                      Goal.openings: strings.goalOpenings,
                      Goal.skills: strings.goalSkills,
                    },
                    value: settings.goal,
                    onChanged: write.goal,
                  ),
                  Choices<int>(
                    title: strings.howLongEachDay,
                    options: {for (final n in DayPlan.choices) n: strings.minutesADay(n)},
                    value: settings.minutes,
                    onChanged: write.minutes,
                  ),
                  Choices<Experience?>(
                    title: strings.howMuchChess,
                    options: {
                      Experience.none: strings.experienceNone,
                      Experience.rules: strings.experienceRules,
                      Experience.club: strings.experienceClub,
                      Experience.advanced: strings.experienceAdvanced,
                    },
                    value: settings.experience,
                    onChanged: (experience) => write.experience(experience!),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 20),
              title: Text(strings.findYourLevel, style: context.text.bodyLarge),
              subtitle: Text(strings.findYourLevelShort, style: context.text.bodyMedium),
              trailing: const Icon(Icons.chevron_right),
              onTap: () async {
                final now = ref.read(clockProvider);
                final test = await openLevelTest(context, settings.experience ?? Experience.rules);
                if (test != null) await write.placed(test, now());
              },
            ),
            heading(strings.chooseOpenings, strings.chooseOpeningsExplained),
            for (final course in courses)
              SwitchListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                secondary: LineBadge(LineStyle.of(course.id), size: 34),
                title: Text(course.title, style: context.text.bodyLarge),
                value: settings.chosen.contains(course.id),
                onChanged: (on) => write.choose(course.id, isLearning: on),
              ),
            heading(strings.recallTitle, strings.recallExplained),
            RadioGroup<double>(
              groupValue: settings.recallTarget,
              onChanged: (value) => write.recallTarget(value ?? 0.9),
              child: Column(
                children: [
                  for (final (value, meaning) in [
                    (0.85, strings.recallLow),
                    (0.9, strings.recallNormal),
                    (0.95, strings.recallHigh),
                  ])
                    RadioListTile<double>(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                      value: value,
                      title: Text(
                        strings.recallOption((value * 100).round()),
                        style: context.text.bodyLarge,
                      ),
                      subtitle: Text(meaning, style: context.text.bodyMedium),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 20),
              title: Text(strings.licences, style: context.text.bodyLarge),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => showLicensePage(context: context, applicationName: 'Tabiya'),
            ),
          ],
        ),
      ),
    );
  }
}
