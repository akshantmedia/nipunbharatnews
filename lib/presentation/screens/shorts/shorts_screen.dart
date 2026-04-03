import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class ShortsScreen extends StatelessWidget {
  const ShortsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> shortsIds = <String>['aqz-KE-bpKQ', 'M7lc1UVf-VE', 'ysz5S6PUM-U'];

    return Scaffold(
      appBar: AppBar(title: const Text('Shorts')),
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: shortsIds.length,
        itemBuilder: (_, int i) {
          final YoutubePlayerController controller = YoutubePlayerController(
            initialVideoId: shortsIds[i],
            flags: const YoutubePlayerFlags(autoPlay: true, mute: false, loop: true),
          );
          return YoutubePlayer(controller: controller, showVideoProgressIndicator: false);
        },
      ),
    );
  }
}
