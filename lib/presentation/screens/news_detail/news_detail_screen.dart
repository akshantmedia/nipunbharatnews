import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/constants/app_constants.dart';
import '../../../data/models/news_post_model.dart';
import '../../controllers/news_controller.dart';

class NewsDetailScreen extends StatefulWidget {
  const NewsDetailScreen({required this.post, super.key});

  final NewsPost post;

  @override
  State<NewsDetailScreen> createState() => _NewsDetailScreenState();
}

class _NewsDetailScreenState extends State<NewsDetailScreen> {
  InterstitialAd? _ad;

  @override
  void initState() {
    super.initState();
    InterstitialAd.load(
      adUnitId: AppConstants.admobInterstitialUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _ad = ad;
          _ad?.show();
        },
        onAdFailedToLoad: (_) {},
      ),
    );
  }

  @override
  void dispose() {
    _ad?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final news = context.watch<NewsController>();
    final bookmarked = news.bookmarks.contains(widget.post.id);

    return Scaffold(
      appBar: AppBar(
        title: const Text('News Details'),
        actions: [
          IconButton(
            onPressed: () => Share.share(widget.post.link),
            icon: const Icon(Icons.share),
          ),
          IconButton(
            onPressed: () => news.toggleBookmark(widget.post.id),
            icon: Icon(bookmarked ? Icons.bookmark : Icons.bookmark_border),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.post.imageUrl.isNotEmpty)
              CachedNetworkImage(
                imageUrl: widget.post.imageUrl,
                height: 240,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(widget.post.title, style: Theme.of(context).textTheme.headlineSmall),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Html(data: widget.post.content),
            ),
          ],
        ),
      ),
    );
  }
}
