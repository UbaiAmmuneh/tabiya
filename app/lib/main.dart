import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'analyse/analyse_screen.dart';
import 'data/providers.dart';
import 'first_run/welcome_screen.dart';
import 'l10n/app_localizations.dart';
import 'learn/learn_screen.dart';
import 'openings/openings_screen.dart';
import 'phone/reminders.dart';
import 'play/play_screen.dart';
import 'today/today_screen.dart';
import 'ui/feel.dart';
import 'ui/look.dart';
import 'ui/theme.dart';
import 'ui/trouble.dart';

void main() => runApp(const ProviderScope(child: TabiyaApp()));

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
    return MaterialApp(
      title: 'Tabiya',
      localizationsDelegates: Strings.localizationsDelegates,
      supportedLocales: Strings.supportedLocales,
      builder: direction == null
          ? null
          : (_, child) => Directionality(textDirection: direction!, child: child!),
      debugShowCheckedModeBanner: false,
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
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
  Widget build(BuildContext context) => Scaffold(
    body: IndexedStack(
      index: _tab,
      children: const [
        TodayScreen(),
        OpeningsScreen(),
        LearnScreen(),
        PlayScreen(),
        AnalyseScreen(),
      ],
    ),
    bottomNavigationBar: NavigationBar(
      selectedIndex: _tab,
      onDestinationSelected: (tab) => setState(() => _tab = tab),
      destinations: [
        NavigationDestination(
          icon: const Icon(Icons.today_outlined),
          label: context.strings.tabToday,
        ),
        NavigationDestination(
          icon: const Icon(Icons.alt_route),
          label: context.strings.tabOpenings,
        ),
        NavigationDestination(
          icon: const Icon(Icons.school_outlined),
          label: context.strings.tabLearn,
        ),
        NavigationDestination(
          icon: const Icon(Icons.castle_outlined),
          label: context.strings.tabPlay,
        ),
        NavigationDestination(
          icon: const Icon(Icons.manage_search),
          label: context.strings.tabAnalyse,
        ),
      ],
    ),
  );
}
