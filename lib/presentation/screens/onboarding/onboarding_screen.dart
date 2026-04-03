import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/onboarding_controller.dart';
import '../home/main_shell_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _index = 0;

  static const pages = [
    'Get real-time breaking news updates.',
    'Watch live coverage and latest videos.',
    'Save bookmarks and read articles offline.',
    'Customize categories and dark mode.',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              onPageChanged: (value) => setState(() => _index = value),
              itemCount: pages.length,
              itemBuilder: (_, i) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    pages[i],
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: FilledButton(
              onPressed: () async {
                if (_index < pages.length - 1) {
                  _controller.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeIn,
                  );
                } else {
                  await context.read<OnboardingController>().completeOnboarding();
                  if (!mounted) return;
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const MainShellScreen()),
                  );
                }
              },
              child: Text(_index == pages.length - 1 ? 'Get Started' : 'Next'),
            ),
          )
        ],
      ),
    );
  }
}
