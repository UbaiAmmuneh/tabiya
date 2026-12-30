import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart';

import 'analyse/analyse_screen.dart';
import 'data/providers.dart';
import 'first_run/welcome_screen.dart';
import 'l10n/app_localizations.dart';
import 'learn/learn_screen.dart';
import 'openings/openings_screen.dart';
import 'phone/reminders.dart';
import 'play/play_screen.dart';
import 'settings/licences.dart';
import 'today/today_screen.dart';
import 'ui/feel.dart';
import 'ui/look.dart';
import 'ui/theme.dart';
import 'ui/trouble.dart';

void main() {
  registerLicences();
  // The boards, the moves and all other numbers have the same digits in every language.
  DateFormat.useNativeDigitsByDefaultFor('ar', false);
  runApp(const ProviderScope(child: TabiyaApp()));
}

class TabiyaApp extends ConsumerWidget {
  const TabiyaApp({super.key, @visibleForTesting this.direction, @visibleForTesting this.home});

  /// Forces a reading direction, to test right-to-left layout before there is a translation.
  final TextDirection? direction;

  /// Opens one screen alone, to test it without the way there.
  final Widget? home;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(
      lookProvider,
      (_, look) => feel.follow(hasSounds: look.hasSounds, vibrates: look.vibrates),
    );
    final language = ref.watch(languageProvider);
    return MaterialApp(
      title: 'Tabiya',
      locale: language,
      localizationsDelegates: Strings.localizationsDelegates,
      supportedLocales: Strings.supportedLocales,
      builder: direction == null
          ? null
          : (_, child) => Directionality(textDirection: direction!, child: child!),
      debugShowCheckedModeBanner: false,
      theme: buildTheme(Brightness.light, language: language?.languageCode),
      darkTheme: buildTheme(Brightness.dark, language: language?.languageCode),
      themeMode: ref.watch(lookProvider.select((look) => look.theme)),
      home: home ?? const _Start(),
    );
  }
}

/// The questions of the first run, or the app itself.
class _Start extends ConsumerStatefulWidget {
  const _Start();

  @override
  ConsumerState<_Start> createState() => _StartState();
}

class _StartState extends ConsumerState<_Start> {
  /// Decided once. What the learner does during the first run must not end it.
  bool? _isNew;

  @override
  Widget build(BuildContext context) {
    final isNew = _isNew ??= ref.watch(needsWelcomeProvider);
    return switch (isNew) {
      null => ref.watch(hasTroubleProvider) ? const Trouble() : const Scaffold(),
      true => WelcomeScreen(onDone: () => setState(() => _isNew = false)),
      false => const HomeShell(),
    };
  }
}

class HomeShell extends ConsumerStatefulWidget {
  const HomeShell({super.key});

  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell> with WidgetsBindingObserver {
  /// The width from which the tabs stand at the side, where they take no height.
  static const _roomForRail = 840.0;

  final _pages = GlobalKey();
  int _tab = 0;
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _lifecycle = AppLifecycleListener(
      onResume: () => ref.read(nowProvider.notifier).refresh(),
      // Engines hold tens of megabytes and must not run in the background.
      onPause: () {
        unawaited(ref.read(engineHubProvider).close());
        unawaited(ref.read(remindersProvider).leave());
      },
    );
  }

  @override
  void didHaveMemoryPressure() => ref.read(engineHubProvider).closeIdle();

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final tabs = [
      (Icons.today_outlined, strings.tabToday),
      (Icons.alt_route, strings.tabOpenings),
      (Icons.school_outlined, strings.tabLearn),
      (Icons.castle_outlined, strings.tabPlay),
      (Icons.manage_search, strings.tabAnalyse),
    ];
    void open(int tab) => setState(() => _tab = tab);
    // Keeps its place in the tree when the screen is turned, and with it what every tab shows.
    final pages = IndexedStack(
      key: _pages,
      index: _tab,
      children: const [
        TodayScreen(),
        OpeningsScreen(),
        LearnScreen(),
        PlayScreen(),
        AnalyseScreen(),
      ],
    );
    if (MediaQuery.sizeOf(context).width < _roomForRail) {
      return Scaffold(
        body: pages,
        bottomNavigationBar: NavigationBar(
          selectedIndex: _tab,
          onDestinationSelected: open,
          destinations: [
            for (final (icon, label) in tabs) NavigationDestination(icon: Icon(icon), label: label),
          ],
        ),
      );
    }
    return Scaffold(
      body: Row(
        children: [
          SafeArea(
            child: NavigationRail(
              selectedIndex: _tab,
              onDestinationSelected: open,
              labelType: NavigationRailLabelType.all,
              scrollable: true,
              destinations: [
                for (final (icon, label) in tabs)
                  NavigationRailDestination(icon: Icon(icon), label: Text(label)),
              ],
            ),
          ),
          VerticalDivider(width: 1, color: context.colors.rule),
          Expanded(child: pages),
        ],
      ),
    );
  }
}
