import 'package:flutter/material.dart';

import 'Lab4/exercise1_core_widgets.dart';
import 'Lab4/exercise2_input_widgets.dart';
import 'Lab4/exercise3_layout_basics.dart';
import 'Lab4/exercise4_scaffold_theme.dart';
import 'Lab4/exercise5_common_fixes.dart';

void main() {
  runApp(const Lab4App());
}

class Lab4App extends StatelessWidget {
  const Lab4App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lab 4 Flutter UI Fundamentals',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const HomeMenu(),
    );
  }
}

class HomeMenu extends StatelessWidget {
  const HomeMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final exercises = [
      MenuItem('Exercise 1 - Core Widgets', const CoreWidgetsDemo()),
      MenuItem('Exercise 2 - Input Widgets', const InputControlsDemo()),
      MenuItem('Exercise 3 - Layout Basics', const LayoutBasicsDemo()),
      MenuItem('Exercise 4 - Scaffold & Theme', const ScaffoldThemeDemo()),
      MenuItem('Exercise 5 - Common UI Fixes', const CommonFixesDemo()),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 4 Exercises'),
      ),
      body: ListView.separated(
        itemCount: exercises.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = exercises[index];

          return ListTile(
            leading: const Icon(Icons.play_circle_outline),
            title: Text(item.title),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => item.page),
              );
            },
          );
        },
      ),
    );
  }
}

class MenuItem {
  final String title;
  final Widget page;

  MenuItem(this.title, this.page);
}