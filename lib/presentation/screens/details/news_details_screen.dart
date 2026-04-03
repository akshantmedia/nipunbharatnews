import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/constants/app_constants.dart';
import '../../../data/models/news_post_model.dart';
import '../../controllers/news_controller.dart';

class NewsDetailsScreen extends ConsumerStatefulWidget {
  const NewsDetailsScreen({super.key, required this.post});

  final NewsPostModel post;

  @override
  ConsumerState<NewsDetailsScreen> createState() => _NewsDetailsScreenState();
}

class _NewsDetailsScreenState extends ConsumerState<NewsDetailsScreen> {
  InterstitialAd? _interstitial;
  bool _bookmarked = false;

  @override
  void initState() {
    super.initState();
    _loadInterstitial();
    _checkBookmark();
  }

  Future<void> _checkBookmark() async {
    final bool res = await ref.read(newsRepositoryProvider).isBookmarked(widget.post.id);
    if (mounted) setState(() => _bookmarked = res);
  }

  void _loadInterstitial() {
    InterstitialAd.load(
      adUnitId: AppConstants.admobInterstitialUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (InterstitialAd ad) {
          _interstitial = ad;
          _interstitial?.show();
        },
        onAdFailedToLoad: (_) {},
      ),
    );
  }

  @override
  void dispose() {
    _interstitial?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('News Details'),
        actions: <Widget>[
          IconButton(
            icon: Icon(_bookmarked ? Icons.bookmark : Icons.bookmark_border),
            onPressed: () async {
              await ref.read(newsRepositoryProvider).toggleBookmark(widget.post);
              setState(() => _bookmarked = !_bookmarked);
            },
          ),
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () => Share.share(widget.post.link),
          ),
        ],
      ),
      body: ListView(
        children: <Widget>[
          if (widget.post.imageUrl.isNotEmpty)
            CachedNetworkImage(imageUrl: widget.post.imageUrl, height: 230, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(widget.post.title, style: Theme.of(context).textTheme.headlineSmall),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Html(data: widget.post.content),
          ),
        ],
      ),
    );
  }
}
