import 'package:flutter/material.dart';

import '../home/main_nav_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _index = 0;

  static const List<(String, String)> _pages = <(String, String)>[
    ('Real-Time Updates', 'Stay informed with instant breaking news alerts.'),
    ('Category-Based Feed', 'Personalize your experience with news categories.'),
    ('Offline Reading', 'Save stories and read even without internet.'),
    ('Videos and Shorts', 'Watch live streams, videos, and shorts from one app.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Expanded(
              child: PageView.builder(
                controller: _controller,
                onPageChanged: (int i) => setState(() => _index = i),
                itemCount: _pages.length,
                itemBuilder: (_, int i) {
                  final (String title, String desc) = _pages[i];
                  return Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Icon(Icons.newspaper_rounded, size: 120, color: Theme.of(context).colorScheme.primary),
                        const SizedBox(height: 24),
                        Text(title, style: Theme.of(context).textTheme.headlineSmall),
                        const SizedBox(height: 12),
                        Text(desc, textAlign: TextAlign.center),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    if (_index < _pages.length - 1) {
                      _controller.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeIn);
                    } else {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute<void>(builder: (_) => const MainNavScreen()),
                      );
                    }
                  },
                  child: Text(_index < _pages.length - 1 ? 'Next' : 'Get Started'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
