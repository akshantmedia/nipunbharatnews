import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/theme/app_theme.dart';
import 'presentation/controllers/auth_controller.dart';
import 'presentation/controllers/news_controller.dart';
import 'presentation/screens/splash/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase + Ads + Local database bootstrap.
  await Firebase.initializeApp();
  await Hive.initFlutter();
  await MobileAds.instance.initialize();

  runApp(const ProviderScope(child: NipunBharatNewsApp()));
}

class NipunBharatNewsApp extends ConsumerWidget {
  const NipunBharatNewsApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(authBootstrapProvider);
    ref.watch(bookmarkBootstrapProvider);

    return MaterialApp(
      title: 'Nipun Bharat News',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const SplashScreen(),
    );
  }
}
