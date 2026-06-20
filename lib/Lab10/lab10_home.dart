import 'package:flutter/material.dart';

import 'mock_login_screen.dart';
import 'real_api_login_screen.dart';
import 'auto_login_screen.dart';
import 'firebase_google_signin_screen.dart';
import 'notification_screen.dart';

class Lab10Home extends StatelessWidget {
  const Lab10Home({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      _Item('Lab 10.1 - Mock Login', const MockLoginScreen()),
      _Item('Lab 10.2 - Real API Login', const RealApiLoginScreen()),
      _Item('Lab 10.3 - Auto Login & Logout', const AutoLoginScreen()),
      _Item(
        'Lab 10.4 - Firebase Google Sign-In',
        const FirebaseGoogleSignInScreen(),
      ),
      _Item('Lab 10.5 - Local Notification', const NotificationScreen()),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 10 - Authentication'),
      ),
      body: ListView.separated(
        itemCount: items.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = items[index];

          return ListTile(
            leading: const Icon(Icons.login),
            title: Text(item.title),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => item.page),
              );
            },
          );
        },
      ),
    );
  }
}

class _Item {
  final String title;
  final Widget page;

  _Item(this.title, this.page);
}