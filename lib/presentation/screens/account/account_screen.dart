import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/app_controller.dart';
import '../../controllers/auth_controller.dart';
import '../admin/admin_dashboard_screen.dart';
import '../bookmarks/bookmarks_screen.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Account')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (auth.user == null) ...[
            TextField(controller: _email, decoration: const InputDecoration(labelText: 'Email')),
            TextField(
              controller: _password,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            const SizedBox(height: 10),
            FilledButton(
              onPressed: () => auth.signInWithEmail(_email.text.trim(), _password.text.trim()),
              child: const Text('Login with Email'),
            ),
            OutlinedButton(
              onPressed: () => auth.signUpWithEmail(_email.text.trim(), _password.text.trim()),
              child: const Text('Signup with Email'),
            ),
            OutlinedButton(
              onPressed: auth.signInWithGoogle,
              child: const Text('Sign in with Google'),
            ),
            OutlinedButton(
              onPressed: auth.signInWithOtpPlaceholder,
              child: const Text('Mobile OTP (integrate verify flow)'),
            ),
          ] else ...[
            ListTile(
              title: Text(auth.user?.displayName ?? 'Logged in user'),
              subtitle: Text(auth.user?.email ?? auth.user?.phoneNumber ?? ''),
              trailing: TextButton(onPressed: auth.logout, child: const Text('Logout')),
            ),
          ],
          const Divider(),
          ListTile(
            title: const Text('Bookmarks'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const BookmarksScreen()),
            ),
          ),
          ListTile(
            title: const Text('Admin Dashboard'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AdminDashboardScreen()),
            ),
          ),
          Consumer<AppController>(
            builder: (_, app, __) => SwitchListTile(
              value: app.themeMode == ThemeMode.dark,
              onChanged: (_) => app.toggleTheme(),
              title: const Text('Dark Mode'),
            ),
          ),
          const ListTile(title: Text('Terms & Conditions')),
          const ListTile(title: Text('Privacy Policy')),
        ],
      ),
    );
  }
}
