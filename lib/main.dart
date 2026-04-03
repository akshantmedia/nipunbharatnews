import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'data/services/notification_service.dart';
import 'presentation/controllers/app_controller.dart';
import 'presentation/controllers/auth_controller.dart';
import 'presentation/controllers/news_controller.dart';
import 'presentation/controllers/onboarding_controller.dart';
import 'presentation/controllers/video_controller.dart';
import 'presentation/screens/splash/splash_screen.dart';
import 'routes/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  await MobileAds.instance.initialize();
  await NotificationService().initialize();

  runApp(const NipunBharatNewsApp());
}

class NipunBharatNewsApp extends StatelessWidget {
  const NipunBharatNewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppController()),
        ChangeNotifierProvider(create: (_) => OnboardingController()..initialize()),
        ChangeNotifierProvider(create: (_) => AuthController()..listenAuthChanges()),
        ChangeNotifierProvider(create: (_) => NewsController()..bootstrap()),
        ChangeNotifierProvider(create: (_) => VideoController()..bootstrap()),
      ],
      child: Consumer<AppController>(
        builder: (context, appController, _) {
          return MaterialApp(
            title: 'Nipun Bharat News',
            debugShowCheckedModeBanner: false,
            themeMode: appController.themeMode,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            onGenerateRoute: AppRouter.onGenerateRoute,
            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}
