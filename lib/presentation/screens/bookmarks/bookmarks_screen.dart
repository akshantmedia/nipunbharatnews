import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../controllers/news_controller.dart';
import '../../widgets/news_card.dart';
import '../details/news_details_screen.dart';

class BookmarksScreen extends ConsumerWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved News')),
      body: FutureBuilder(
        future: ref.read(newsRepositoryProvider).bookmarks(),
        builder: (_, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final items = snapshot.data!;
          if (items.isEmpty) return const Center(child: Text('No bookmarks yet'));
          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (_, int i) => NewsCard(
              post: items[i],
              onTap: () => Navigator.of(context)
                  .push(MaterialPageRoute<void>(builder: (_) => NewsDetailsScreen(post: items[i]))),
            ),
          );
        },
      ),
    );
  }
}
