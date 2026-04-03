import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideosScreen extends StatelessWidget {
  const VideosScreen({super.key});

  static const ids = ['5qap5aO4i9A', 'jfKfPfyJRdk', '21X5lGlDOfg'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Videos')),
      body: ListView.builder(
        itemCount: ids.length,
        itemBuilder: (_, index) {
          final controller = YoutubePlayerController(
            initialVideoId: ids[index],
            flags: const YoutubePlayerFlags(autoPlay: false),
          );
          return Padding(
            padding: const EdgeInsets.all(8),
            child: YoutubePlayer(controller: controller),
          );
        },
      ),
    );
  }
}
