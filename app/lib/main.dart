import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'data/providers.dart';
import 'openings/openings_screen.dart';
import 'today/today_screen.dart';
import 'ui/theme.dart';

void main() => runApp(const ProviderScope(child: TabiyaApp()));

class TabiyaApp extends StatelessWidget {
  const TabiyaApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Tabiya',
    debugShowCheckedModeBanner: false,
    theme: buildTheme(Brightness.light),
    darkTheme: buildTheme(Brightness.dark),
    home: const HomeShell(),
  );
}

class HomeShell extends ConsumerStatefulWidget {
  const HomeShell({super.key});

  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell> {
  int _tab = 0;
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () => ref.read(nowProvider.notifier).refresh(),
      // Engines hold tens of megabytes and must not run in the background.
      onPause: () => ref.read(engineHubProvider).close(),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: IndexedStack(index: _tab, children: const [TodayScreen(), OpeningsScreen()]),
    bottomNavigationBar: NavigationBar(
      selectedIndex: _tab,
      onDestinationSelected: (tab) => setState(() => _tab = tab),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.today_outlined), label: 'Today'),
        NavigationDestination(icon: Icon(Icons.alt_route), label: 'Openings'),
      ],
    ),
  );
}
