import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/database.dart';
import '../data/providers.dart';
import '../ui/page_list.dart';
import '../ui/theme.dart';
import 'analysis_screen.dart';
import 'analysis_store.dart';
import 'paste_screen.dart';
import 'position_editor.dart';

final analysesProvider = StreamProvider((ref) => ref.watch(databaseProvider).watchAnalyses());

/// Where analyses begin, and where the earlier ones are kept.
class AnalyseScreen extends ConsumerWidget {
  const AnalyseScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final saved = ref.watch(analysesProvider).value ?? const <SavedAnalysis>[];
    final dates = DateFormat.yMMMd(context.dateLanguage);
    void show(Widget page) =>
        Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
    Widget way(IconData icon, String title, String about, Widget Function() page) => ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      leading: Icon(icon, color: context.colors.ink),
      title: Text(title, style: context.text.titleMedium),
      subtitle: Text(about, style: context.text.bodyMedium),
      onTap: () => show(page()),
    );
    // The first rows are always the same, the rest are read as they come into sight.
    final top = [
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
        child: Text(strings.tabAnalyse, style: context.text.headlineMedium),
      ),
      way(
        Icons.alt_route,
        strings.newAnalysis,
        strings.newAnalysisAbout,
        () => AnalysisScreen(tree: MoveTree(), panel: AnalysisPanel.openings),
      ),
      way(
        Icons.grid_on,
        strings.setUpPosition,
        strings.setUpPositionAbout,
        () => const PositionEditor(),
      ),
      way(
        Icons.content_paste,
        strings.pasteGame,
        strings.pasteGameAbout,
        () => const PasteScreen(),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 4),
        child: Text(strings.yourAnalyses, style: context.text.titleLarge),
      ),
      if (saved.isEmpty)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(strings.noAnalyses, style: context.text.bodyLarge),
        ),
    ];
    return Scaffold(
      body: SafeArea(
        child: PageList.builder(
          padding: const EdgeInsets.only(top: 20, bottom: 24),
          itemCount: top.length + saved.length,
          itemBuilder: (context, i) {
            if (i < top.length) return top[i];
            final analysis = saved[i - top.length];
            final title = analysis.title ?? analysis.opening ?? strings.anAnalysis;
            return ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 20),
              title: Text(title, style: context.text.titleMedium),
              subtitle: Text(
                [
                  if (analysis.title != null) ?analysis.opening,
                  dates.format(analysis.at.toLocal()),
                ].join('\n'),
                style: context.text.bodyMedium,
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () async {
                if (savedAnalysis(analysis) case final page?) return show(page);
                if (!await askToDelete(context, strings.analysisUnreadable)) return;
                if (context.mounted) await ref.read(databaseProvider).deleteAnalysis(analysis.id);
              },
            );
          },
        ),
      ),
    );
  }
}
