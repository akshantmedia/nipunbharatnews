import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class ShortsScreen extends StatelessWidget {
  const ShortsScreen({super.key});

  static const shortsIds = ['iik25wqIuFo', 'aqz-KE-bpKQ', 'M7lc1UVf-VE'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shorts')),
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: shortsIds.length,
        itemBuilder: (_, index) {
          final controller = YoutubePlayerController(
            initialVideoId: shortsIds[index],
            flags: const YoutubePlayerFlags(autoPlay: true),
          );
          return YoutubePlayer(controller: controller);
        },
      ),
    );
  }
}
