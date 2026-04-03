import 'package:flutter/material.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          Card(
            child: ListTile(
              leading: const Icon(Icons.post_add),
              title: const Text('Create News Post'),
              subtitle: const Text('Draft and publish a new article to Firestore.'),
              trailing: FilledButton(onPressed: () {}, child: const Text('Open')),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.analytics_outlined),
              title: const Text('Analytics'),
              subtitle: const Text('Today: 12K active users · 35K page views'),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.notifications_active_outlined),
              title: const Text('Push Notification Composer'),
              subtitle: const Text('Send breaking alerts to all subscribers.'),
              trailing: OutlinedButton(onPressed: () {}, child: const Text('Compose')),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.people_alt_outlined),
              title: const Text('Role Management'),
              subtitle: const Text('Assign admin/editor/reporter roles from Firebase.'),
            ),
          ),
        ],
      ),
    );
  }
}
