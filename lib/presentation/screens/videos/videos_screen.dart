import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../../controllers/video_controller.dart';

class VideosScreen extends StatelessWidget {
  const VideosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<VideoController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Videos')),
      body: ListView.builder(
        itemCount: controller.videos.length,
        itemBuilder: (_, index) {
          final videoId = controller.videos[index];
          return Padding(
            padding: const EdgeInsets.all(12),
            child: YoutubePlayer(
              controller: YoutubePlayerController(
                initialVideoId: videoId,
                flags: const YoutubePlayerFlags(autoPlay: false),
              ),
              showVideoProgressIndicator: true,
            ),
          );
        },
      ),
    );
  }
}
