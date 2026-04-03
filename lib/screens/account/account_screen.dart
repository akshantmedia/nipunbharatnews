import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../controllers/providers.dart';
import '../admin/admin_dashboard_screen.dart';

class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authServiceProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Account')),
      body: StreamBuilder<User?>(
        stream: auth.authChanges,
        builder: (_, snapshot) {
          final user = snapshot.data;
          if (user == null) {
            return _AuthPanel(auth: auth);
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              CircleAvatar(radius: 32, child: Text(user.email?.substring(0, 1).toUpperCase() ?? 'U')),
              const SizedBox(height: 12),
              Text(user.email ?? user.phoneNumber ?? 'Signed in user'),
              const Divider(),
              ListTile(
                title: const Text('Terms & Conditions'),
                onTap: () {},
              ),
              ListTile(
                title: const Text('Privacy Policy'),
                onTap: () {},
              ),
              ListTile(
                title: const Text('Admin Dashboard'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AdminDashboardScreen()),
                  );
                },
              ),
              FilledButton(
                onPressed: auth.logout,
                child: const Text('Logout'),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _AuthPanel extends StatefulWidget {
  final dynamic auth;

  const _AuthPanel({required this.auth});

  @override
  State<_AuthPanel> createState() => _AuthPanelState();
}

class _AuthPanelState extends State<_AuthPanel> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TextField(controller: _email, decoration: const InputDecoration(labelText: 'Email')),
        const SizedBox(height: 8),
        TextField(
          controller: _password,
          obscureText: true,
          decoration: const InputDecoration(labelText: 'Password'),
        ),
        const SizedBox(height: 12),
        FilledButton(
          onPressed: () => widget.auth.loginEmail(_email.text, _password.text),
          child: const Text('Login with Email'),
        ),
        OutlinedButton(
          onPressed: () => widget.auth.signupEmail(_email.text, _password.text),
          child: const Text('Signup with Email'),
        ),
        OutlinedButton(
          onPressed: () => widget.auth.signInWithGoogle(),
          child: const Text('Google Sign-In'),
        ),
      ],
    );
  }
}
