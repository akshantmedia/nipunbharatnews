import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/onboarding_controller.dart';
import '../onboarding/onboarding_screen.dart';
import '../home/main_shell_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(seconds: 2), _route);
  }

  void _route() {
    final onboarding = context.read<OnboardingController>();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) =>
            onboarding.isCompleted ? const MainShellScreen() : const OnboardingScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Nipun Bharat News', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
