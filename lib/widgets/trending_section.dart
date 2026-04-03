import 'package:flutter/material.dart';

import '../core/utils/html_utils.dart';
import '../models/news_article.dart';

class TrendingSection extends StatelessWidget {
  final List<NewsArticle> articles;
  final ValueChanged<NewsArticle> onTap;

  const TrendingSection({
    super.key,
    required this.articles,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (articles.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            'Trending News',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        ...articles.map(
          (e) => ListTile(
            leading: const Icon(Icons.trending_up),
            title: Text(HtmlUtils.stripHtmlTags(e.title), maxLines: 1),
            onTap: () => onTap(e),
          ),
        ),
      ],
    );
  }
}
