import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/providers.dart';
import '../first_run/level_test.dart';
import '../today/session.dart';
import '../ui/choices.dart';
import '../ui/theme.dart';
import 'settings_screen.dart';

/// What to learn, how much, and how well to remember it.
class LearningPage extends ConsumerWidget {
  const LearningPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final settings = ref.watch(settingsProvider).value ?? const AppSettings();
    final write = ref.read(settingsWriterProvider);
    return SettingsPage(
      title: strings.settingsLearning,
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
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(strings.recallTitle, style: context.text.titleMedium),
              const SizedBox(height: 4),
              Text(strings.recallExplained, style: context.text.bodyMedium),
            ],
          ),
        ),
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
      ],
    );
  }
}
