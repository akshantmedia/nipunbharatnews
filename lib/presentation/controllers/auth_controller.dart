import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/services/auth_service.dart';
import '../../data/services/notification_service.dart';

final Provider<AuthService> authServiceProvider = Provider<AuthService>((Ref ref) => AuthService());

final StreamProvider<User?> authStateProvider =
    StreamProvider<User?>((Ref ref) => ref.read(authServiceProvider).authStateChanges);

final FutureProvider<void> authBootstrapProvider = FutureProvider<void>((Ref ref) async {
  await NotificationService().initialize();
});
