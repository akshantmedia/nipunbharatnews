import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/news_controller.dart';
import '../news_detail/news_detail_screen.dart';
import '../../widgets/news_card.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final news = context.watch<NewsController>();
    final bookmarked = news.posts.where((p) => news.bookmarks.contains(p.id)).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Saved Bookmarks')),
      body: ListView.builder(
        itemCount: bookmarked.length,
        itemBuilder: (_, index) {
          final post = bookmarked[index];
          return NewsCard(
            post: post,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => NewsDetailScreen(post: post)),
            ),
          );
        },
      ),
    );
  }
}
