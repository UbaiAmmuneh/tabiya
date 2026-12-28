import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../data/providers.dart';
import '../ui/feel.dart';
import '../ui/look.dart';
import '../ui/theme.dart';
import 'settings_screen.dart';

/// What the learner hears and feels, and how moves can be entered.
class SoundPage extends ConsumerWidget {
  const SoundPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final look = ref.watch(lookProvider);
    final write = ref.read(settingsWriterProvider);
    return SettingsPage(
      title: strings.settingsSound,
      children: [
        SettingsSwitch(
          title: strings.playSounds,
          about: strings.playSoundsAbout,
          value: look.hasSounds,
          onChanged: (on) async {
            await write.look('sounds', on);
            feel.follow(hasSounds: on);
            feel.play(Sound.move);
          },
        ),
        SettingsSwitch(
          title: strings.vibrateSetting,
          about: strings.vibrateAbout,
          value: look.vibrates,
          onChanged: (on) async {
            await write.look('vibrates', on);
            feel.follow(vibrates: on);
            feel.light();
          },
        ),
        SettingsSwitch(
          title: strings.typeMovesSetting,
          about: strings.typeMovesAbout,
          value: look.typesMoves,
          onChanged: (on) => write.look('types', on),
        ),
      ],
    );
  }
}
