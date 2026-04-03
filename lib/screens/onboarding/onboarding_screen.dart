import 'package:flutter/material.dart';

import '../home/main_nav_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;

  final pages = const [
    ('Welcome', 'Get trusted breaking news and live updates.'),
    ('Explore', 'Filter by categories and discover trending stories.'),
    ('Watch', 'Watch live streams, videos and shorts in one app.'),
    ('Save', 'Bookmark stories and read them offline anytime.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: pages.length,
              onPageChanged: (value) => setState(() => _index = value),
              itemBuilder: (_, i) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(pages[i].$1, style: Theme.of(context).textTheme.headlineMedium),
                      const SizedBox(height: 12),
                      Text(pages[i].$2, textAlign: TextAlign.center),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: FilledButton(
              onPressed: () {
                if (_index == pages.length - 1) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const MainNavScreen()),
                  );
                } else {
                  _controller.nextPage(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                  );
                }
              },
              child: Text(_index == pages.length - 1 ? 'Get Started' : 'Next'),
            ),
          ),
        ],
      ),
    );
  }
}
