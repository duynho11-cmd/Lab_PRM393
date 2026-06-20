import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';

import 'Lab4/exercise1_core_widgets.dart';
import 'Lab4/exercise2_input_widgets.dart';
import 'Lab4/exercise3_layout_basics.dart';
import 'Lab4/exercise4_scaffold_theme.dart';
import 'Lab4/exercise5_common_fixes.dart';

import 'Lab5/home_screen.dart';
import 'Lab6/responsive_movie_screen.dart';
import 'Lab7/signup_screen.dart';
import 'Lab8/screens/api_posts_screen.dart';
import 'Lab9/product_json_screen.dart';
import 'Lab10/lab10_home.dart';
import 'Lab10/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await NotificationService.init();

  runApp(const LabApp());
}

class LabApp extends StatelessWidget {
  const LabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PRM Labs',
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
      MenuItem('Lab 4 - Exercise 1 Core Widgets', const CoreWidgetsDemo()),
      MenuItem('Lab 4 - Exercise 2 Input Widgets', const InputControlsDemo()),
      MenuItem('Lab 4 - Exercise 3 Layout Basics', const LayoutBasicsDemo()),
      MenuItem('Lab 4 - Exercise 4 Scaffold & Theme', const ScaffoldThemeDemo()),
      MenuItem('Lab 4 - Exercise 5 Common UI Fixes', const CommonFixesDemo()),
      MenuItem('Lab 5 - Movie Detail App', const MovieHomeScreen()),
      MenuItem('Lab 6 - Responsive Movie Browser', const ResponsiveMovieScreen()),
      MenuItem('Lab 7 - Signup Form Validation', const SignupScreen()),
      MenuItem('Lab 8 - REST API List Screen', const ApiPostsScreen()),
      MenuItem('Lab 9 - Local JSON Storage', const ProductJsonScreen()),
      MenuItem('Lab 10 - Authentication & Notifications', const Lab10Home()),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('PRM Labs'),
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