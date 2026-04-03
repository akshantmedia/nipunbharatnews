import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideosScreen extends StatefulWidget {
  const VideosScreen({super.key});

  @override
  State<VideosScreen> createState() => _VideosScreenState();
}

class _VideosScreenState extends State<VideosScreen> {
  final List<String> _videoIds = <String>['dQw4w9WgXcQ', '9bZkp7q19f0', '3JZ_D3ELwOQ'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Videos')),
      body: ListView.builder(
        itemCount: _videoIds.length,
        itemBuilder: (_, int i) {
          final YoutubePlayerController controller = YoutubePlayerController(
            initialVideoId: _videoIds[i],
            flags: const YoutubePlayerFlags(autoPlay: false),
          );
          return Padding(
            padding: const EdgeInsets.all(12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: YoutubePlayer(controller: controller, showVideoProgressIndicator: true),
            ),
          );
        },
      ),
    );
  }
}
