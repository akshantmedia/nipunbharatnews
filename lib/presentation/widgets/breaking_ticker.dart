import 'dart:async';

import 'package:flutter/material.dart';

class BreakingTicker extends StatefulWidget {
  const BreakingTicker({super.key, required this.headlines});

  final List<String> headlines;

  @override
  State<BreakingTicker> createState() => _BreakingTickerState();
}

class _BreakingTickerState extends State<BreakingTicker> {
  late final PageController _controller;
  Timer? _timer;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController();
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!mounted || widget.headlines.isEmpty) return;
      _index = (_index + 1) % widget.headlines.length;
      _controller.animateToPage(_index,
          duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.headlines.isEmpty) return const SizedBox.shrink();

    return Container(
      height: 42,
      color: Colors.red,
      child: Row(
        children: <Widget>[
          Container(
            color: Colors.black,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: const Center(
              child: Text('BREAKING', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: widget.headlines.length,
              itemBuilder: (_, int i) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Text(widget.headlines[i],
                    maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
