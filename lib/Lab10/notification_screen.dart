import 'package:flutter/material.dart';
import 'notification_service.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  Future<void> _showNotification() async {
    await NotificationService.showNotification();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 10.5 - Notification'),
      ),
      body: Center(
        child: ElevatedButton.icon(
          onPressed: _showNotification,
          icon: const Icon(Icons.notifications_active),
          label: const Text('Hiển thị thông báo'),
        ),
      ),
    );
  }
}