import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../controllers/providers.dart';
import '../../core/utils/html_utils.dart';
import '../../models/news_article.dart';
import '../../services/ads_service.dart';

class NewsDetailScreen extends ConsumerStatefulWidget {
  final NewsArticle article;

  const NewsDetailScreen({super.key, required this.article});

  @override
  ConsumerState<NewsDetailScreen> createState() => _NewsDetailScreenState();
}

class _NewsDetailScreenState extends ConsumerState<NewsDetailScreen> {
  final AdsService _adsService = AdsService();

  @override
  void initState() {
    super.initState();
    _adsService.loadInterstitial();
    _adsService.showInterstitial();
  }

  @override
  Widget build(BuildContext context) {
    final bookmarks = ref.watch(bookmarkProvider);
    final isSaved = bookmarks.contains(widget.article.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(HtmlUtils.stripHtmlTags(widget.article.title)),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () => Share.share(widget.article.link),
          ),
          IconButton(
            icon: Icon(isSaved ? Icons.bookmark : Icons.bookmark_border),
            onPressed: () => ref.read(bookmarkProvider.notifier).toggle(widget.article.id),
          ),
        ],
      ),
      body: ListView(
        children: [
          if (widget.article.imageUrl.isNotEmpty)
            CachedNetworkImage(imageUrl: widget.article.imageUrl, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Html(data: widget.article.content),
          ),
        ],
      ),
    );
  }
}
