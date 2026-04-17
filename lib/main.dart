import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'data/repositories/journal_repository.dart';
import 'data/repositories/session_repository.dart';
import 'features/ambience/screens/ambience_library_screen.dart';
import 'features/journal/controller/journal_controller.dart';
import 'features/journal/screens/journal_history_screen.dart';
import 'features/journal/screens/journal_screen.dart';
import 'features/player/controller/player_controller.dart';
import 'features/player/widgets/mini_player.dart';
import 'shared/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  final Box<dynamic> appBox = await Hive.openBox<dynamic>('immersive_app_box');

  runApp(
    ProviderScope(
      overrides: <Override>[
        journalRepositoryProvider.overrideWithValue(JournalRepository(appBox)),
        sessionRepositoryProvider.overrideWithValue(SessionRepository(appBox)),
      ],
      child: const ImmersiveApp(),
    ),
  );
}

class ImmersiveApp extends StatelessWidget {
  const ImmersiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Arvyax Immersive',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.build(),
      home: const AppShell(),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  static const List<String> _titles = <String>[
    'Ambience Library',
    'Journal',
    'Journal History',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_index])),
      body: SafeArea(
        child: IndexedStack(
          index: _index,
          children: const <Widget>[
            AmbienceLibraryScreen(),
            JournalScreen(),
            JournalHistoryScreen(),
          ],
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const MiniPlayer(),
          NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: (int index) => setState(() => _index = index),
            destinations: const <Widget>[
              NavigationDestination(icon: Icon(Icons.library_music_rounded), label: 'Ambience'),
              NavigationDestination(icon: Icon(Icons.edit_note_rounded), label: 'Journal'),
              NavigationDestination(icon: Icon(Icons.history_rounded), label: 'History'),
            ],
          ),
        ],
      ),
    );
  }
}
