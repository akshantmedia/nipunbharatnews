import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final _title = TextEditingController();
  final _content = TextEditingController();

  Future<void> _postNews() async {
    await FirebaseFirestore.instance.collection('admin_posts').add({
      'title': _title.text.trim(),
      'content': _content.text.trim(),
      'createdAt': FieldValue.serverTimestamp(),
    });
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('News posted to Firestore')));
    _title.clear();
    _content.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Panel Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(controller: _title, decoration: const InputDecoration(labelText: 'News Title')),
          const SizedBox(height: 8),
          TextField(
            controller: _content,
            maxLines: 5,
            decoration: const InputDecoration(labelText: 'News Content'),
          ),
          const SizedBox(height: 12),
          FilledButton(onPressed: _postNews, child: const Text('Publish News')),
          const SizedBox(height: 20),
          const Text('Recent Admin Posts', style: TextStyle(fontWeight: FontWeight.bold)),
          StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
            stream: FirebaseFirestore.instance
                .collection('admin_posts')
                .orderBy('createdAt', descending: true)
                .limit(20)
                .snapshots(),
            builder: (_, snapshot) {
              if (!snapshot.hasData) return const CircularProgressIndicator();
              final docs = snapshot.data!.docs;
              return Column(
                children: docs
                    .map((doc) => ListTile(
                          title: Text(doc.data()['title'] ?? ''),
                          subtitle: Text((doc.data()['content'] ?? '').toString()),
                        ))
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}
