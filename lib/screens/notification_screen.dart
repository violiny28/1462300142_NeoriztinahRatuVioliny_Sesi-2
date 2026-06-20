import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> notifications = [
      "Breaking News: SpaceX launches new rocket",
      "NASA discovers new exoplanet",
      "International space updates available",
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Notifications")),

      body: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.notifications),
            title: Text(notifications[index]),
          );
        },
      ),
    );
  }
}
