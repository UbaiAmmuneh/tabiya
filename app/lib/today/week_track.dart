import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../ui/theme.dart';
import 'session.dart';

/// The last seven days as stops on a line, filled in on days with practice.
class WeekTrack extends StatelessWidget {
  const WeekTrack({super.key, required this.practised, required this.now});

  final List<DateTime> practised;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final streak = practiceStreak(practised, now);
    final language = context.dateLanguage;
    final days = [for (var i = 6; i >= 0; i--) DateTime(now.year, now.month, now.day - i, 12)];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(strings.streak(streak), style: context.text.titleMedium)),
            // The line leads to the page about everything reached so far.
            Icon(Icons.chevron_right, semanticLabel: strings.yourProgress),
          ],
        ),
        const SizedBox(height: 10),
        ExcludeSemantics(
          child: Stack(
            children: [
              PositionedDirectional(
                top: 7,
                start: 12,
                end: 12,
                child: Container(height: 4, color: context.colors.rule),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  for (final day in days)
                    SizedBox(
                      width: 28,
                      child: Column(
                        children: [
                          _Dot(done: practised.any((p) => isSameDay(p, day))),
                          const SizedBox(height: 6),
                          Text(
                            DateFormat.E(language).format(day).characters.first,
                            textScaler: MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.4),
                            style: context.text.bodyMedium!.copyWith(
                              fontWeight: isSameDay(day, now) ? FontWeight.w700 : null,
                              color: isSameDay(day, now) ? context.colors.ink : null,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
        if (streak > 0) ...[
          const SizedBox(height: 6),
          Text(strings.streakExplained, style: context.text.bodyMedium),
        ],
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.done});

  final bool done;

  @override
  Widget build(BuildContext context) => Container(
    width: 18,
    height: 18,
    decoration: BoxDecoration(
      color: done ? context.colors.ink : context.colors.paper,
      shape: BoxShape.circle,
      border: Border.all(color: done ? context.colors.ink : context.colors.rule, width: 4),
    ),
  );
}
