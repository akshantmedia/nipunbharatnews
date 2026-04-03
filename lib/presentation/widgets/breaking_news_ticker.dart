import 'package:flutter/material.dart';

class BreakingNewsTicker extends StatefulWidget {
  const BreakingNewsTicker({required this.headlines, super.key});

  final List<String> headlines;

  @override
  State<BreakingNewsTicker> createState() => _BreakingNewsTickerState();
}

class _BreakingNewsTickerState extends State<BreakingNewsTicker> {
  final PageController _controller = PageController(viewportFraction: 1);

  @override
  void initState() {
    super.initState();
    Future.doWhile(() async {
      await Future<void>.delayed(const Duration(seconds: 3));
      if (!mounted || widget.headlines.isEmpty) return false;
      final next = ((_controller.page ?? 0).round() + 1) % widget.headlines.length;
      await _controller.animateToPage(
        next,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
      return true;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.headlines.isEmpty) return const SizedBox.shrink();
    return Container(
      color: Colors.red,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          const Text('BREAKING', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(width: 8),
          Expanded(
            child: SizedBox(
              height: 20,
              child: PageView.builder(
                controller: _controller,
                itemCount: widget.headlines.length,
                itemBuilder: (context, index) {
                  return Text(
                    widget.headlines[index],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
