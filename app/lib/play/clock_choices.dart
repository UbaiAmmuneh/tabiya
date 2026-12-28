import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../ui/choices.dart';
import '../ui/line_button.dart';
import '../ui/theme.dart';
import 'game_setup.dart';

String clockName(BuildContext context, TimeControl clock) => clock.increment == Duration.zero
    ? context.strings.clockMinutes(clock.initial.inMinutes)
    : context.strings.clockWithIncrement(clock.initial.inMinutes, clock.increment.inSeconds);

/// No clock, one of the usual ones, or one of the players' own making.
class ClockChoices extends StatelessWidget {
  const ClockChoices({super.key, required this.value, required this.onChanged});

  final TimeControl? value;
  final ValueChanged<TimeControl?> onChanged;

  /// Stands for the choice that leads to the sheet. No real clock is empty.
  static const _other = TimeControl(Duration.zero);

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    return Choices<TimeControl?>(
      title: strings.clockTitle,
      options: {
        null: strings.noClock,
        for (final clock in {...GameSetup.clocks, ?value}) clock: clockName(context, clock),
        _other: strings.otherClock,
      },
      value: value,
      onChanged: (clock) async {
        if (clock != _other) return onChanged(clock);
        final own = await showModalBottomSheet<TimeControl>(
          context: context,
          showDragHandle: true,
          isScrollControlled: true,
          backgroundColor: context.colors.paper,
          builder: (_) => _ClockSheet(start: value ?? GameSetup.clocks.first),
        );
        if (own != null) onChanged(own);
      },
    );
  }
}

class _ClockSheet extends StatefulWidget {
  const _ClockSheet({required this.start});

  final TimeControl start;

  @override
  State<_ClockSheet> createState() => _ClockSheetState();
}

class _ClockSheetState extends State<_ClockSheet> {
  static const _minutes = [1, 2, 3, 5, 7, 10, 15, 20, 25, 30, 45, 60, 90];
  static const _seconds = [0, 1, 2, 3, 5, 10, 15, 20, 30, 45, 60];

  late int _minute = _nearest(_minutes, widget.start.initial.inMinutes);
  late int _second = _nearest(_seconds, widget.start.increment.inSeconds);

  /// The place of the last value that is not larger.
  static int _nearest(List<int> values, int wanted) =>
      values.lastIndexWhere((v) => v <= wanted).clamp(0, values.length - 1);

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    Widget slider(String Function(int) name, List<int> values, int at, ValueChanged<int> change) =>
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name(values[at]), style: context.text.titleMedium),
            Slider(
              value: at.toDouble(),
              max: values.length - 1,
              divisions: values.length - 1,
              semanticFormatterCallback: (i) => name(values[i.round()]),
              activeColor: context.colors.ink,
              inactiveColor: context.colors.rule,
              onChanged: (i) => setState(() => change(i.round())),
            ),
          ],
        );
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            slider(strings.minutesEach, _minutes, _minute, (i) => _minute = i),
            const SizedBox(height: 12),
            slider(strings.secondsAdded, _seconds, _second, (i) => _second = i),
            const SizedBox(height: 16),
            LineButton(
              label: strings.useThisClock,
              onPressed: () => Navigator.of(context).pop(
                TimeControl(
                  Duration(minutes: _minutes[_minute]),
                  Duration(seconds: _seconds[_second]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
