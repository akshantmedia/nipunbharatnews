import 'package:flutter/material.dart';

class BreakingNewsTicker extends StatelessWidget {
  final List<String> headlines;

  const BreakingNewsTicker({super.key, required this.headlines});

  @override
  Widget build(BuildContext context) {
    if (headlines.isEmpty) return const SizedBox.shrink();
    return Container(
      color: Colors.red,
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          const Text(
            'BREAKING',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: headlines.length,
              itemBuilder: (_, i) => Padding(
                padding: const EdgeInsets.only(right: 24, top: 8),
                child: Text(
                  headlines[i],
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
