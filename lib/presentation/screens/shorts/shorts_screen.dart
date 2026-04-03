import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../../controllers/video_controller.dart';

class ShortsScreen extends StatelessWidget {
  const ShortsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<VideoController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Shorts')),
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: controller.shorts.length,
        itemBuilder: (_, index) {
          return YoutubePlayer(
            controller: YoutubePlayerController(
              initialVideoId: controller.shorts[index],
              flags: const YoutubePlayerFlags(autoPlay: true, mute: false),
            ),
          );
        },
      ),
    );
  }
}
