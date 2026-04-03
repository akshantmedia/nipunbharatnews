import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../controllers/auth_controller.dart';
import '../admin/admin_dashboard_screen.dart';
import '../bookmarks/bookmarks_screen.dart';

class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<User?> auth = ref.watch(authStateProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Account')),
      body: auth.when(
        data: (User? user) => user == null ? _AuthPanel(ref: ref) : _ProfilePanel(user: user, ref: ref),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => const Center(child: Text('Unable to load account state')),
      ),
    );
  }
}

class _AuthPanel extends StatelessWidget {
  const _AuthPanel({required this.ref});

  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    final TextEditingController email = TextEditingController();
    final TextEditingController pass = TextEditingController();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        TextField(controller: email, decoration: const InputDecoration(labelText: 'Email')),
        const SizedBox(height: 8),
        TextField(controller: pass, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
        const SizedBox(height: 12),
        FilledButton(
          onPressed: () => ref.read(authServiceProvider).signInWithEmail(email.text.trim(), pass.text.trim()),
          child: const Text('Login with Email'),
        ),
        OutlinedButton(
          onPressed: () => ref.read(authServiceProvider).signUpWithEmail(email.text.trim(), pass.text.trim()),
          child: const Text('Signup with Email'),
        ),
        OutlinedButton(
          onPressed: () => ref.read(authServiceProvider).signInWithGoogle(),
          child: const Text('Continue with Google'),
        ),
      ],
    );
  }
}

class _ProfilePanel extends StatelessWidget {
  const _ProfilePanel({required this.user, required this.ref});

  final User user;
  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: <Widget>[
        UserAccountsDrawerHeader(
          accountName: Text(user.displayName ?? 'Nipun User'),
          accountEmail: Text(user.email ?? user.phoneNumber ?? 'No email'),
        ),
        ListTile(
          leading: const Icon(Icons.bookmark_outline),
          title: const Text('Bookmarks'),
          onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const BookmarksScreen())),
        ),
        ListTile(
          leading: const Icon(Icons.admin_panel_settings_outlined),
          title: const Text('Admin Dashboard UI'),
          onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const AdminDashboardScreen())),
        ),
        ListTile(
          leading: const Icon(Icons.description_outlined),
          title: const Text('Terms & Conditions'),
          onTap: () => launchUrl(Uri.parse('https://nipunbharatnews.com/terms-and-conditions/')),
        ),
        ListTile(
          leading: const Icon(Icons.privacy_tip_outlined),
          title: const Text('Privacy Policy'),
          onTap: () => launchUrl(Uri.parse('https://nipunbharatnews.com/privacy-policy/')),
        ),
        ListTile(
          leading: const Icon(Icons.logout),
          title: const Text('Logout'),
          onTap: () => ref.read(authServiceProvider).logout(),
        ),
      ],
    );
  }
}
