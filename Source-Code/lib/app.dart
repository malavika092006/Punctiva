import 'package:flutter/material.dart';

import 'core/constants/app_strings.dart';
import 'core/theme/app_theme.dart';
import 'screens/home_screen.dart';
import 'screens/learn_screen.dart';
import 'screens/practice_hub_screen.dart';
import 'screens/progress_screen.dart';
import 'screens/settings_screen.dart';
import 'state/punctiva_controller.dart';

class PunctivaApp extends StatefulWidget {
  const PunctivaApp({super.key, this.controller});

  final PunctivaController? controller;

  @override
  State<PunctivaApp> createState() => _PunctivaAppState();
}

class _PunctivaAppState extends State<PunctivaApp> {
  late final PunctivaController _controller;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? PunctivaController();
    if (!_controller.initialized) {
      _controller.init();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        return MaterialApp(
          title: AppStrings.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: _controller.settings.themeMode,
          builder: (context, child) {
            final mq = MediaQuery.of(context);
            return MediaQuery(
              data: mq.copyWith(
                textScaler: TextScaler.linear(_controller.settings.fontScale),
              ),
              child: child ?? const SizedBox.shrink(),
            );
          },
          home: PunctivaShell(controller: _controller),
        );
      },
    );
  }
}

class PunctivaShell extends StatefulWidget {
  const PunctivaShell({super.key, required this.controller});

  final PunctivaController controller;

  @override
  State<PunctivaShell> createState() => _PunctivaShellState();
}

class _PunctivaShellState extends State<PunctivaShell> {
  int _selectedIndex = 0;

  void _openTab(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      HomeScreen(controller: widget.controller, onNavigateTab: _openTab),
      LearnScreen(controller: widget.controller),
      PracticeHubScreen(controller: widget.controller),
      ProgressScreen(controller: widget.controller),
    ];

    const titles = ['Punctiva', 'Learn Rules', 'Practice Hub', 'Progress'];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          titles[_selectedIndex],
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => SettingsScreen(controller: widget.controller),
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(child: screens[_selectedIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _openTab,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Learn',
          ),
          NavigationDestination(
            icon: Icon(Icons.quiz_outlined),
            selectedIcon: Icon(Icons.quiz),
            label: 'Practice',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights),
            label: 'Progress',
          ),
        ],
      ),
    );
  }
}
