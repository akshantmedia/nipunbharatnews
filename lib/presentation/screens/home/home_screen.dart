import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../../../core/constants/app_constants.dart';
import '../../controllers/news_controller.dart';
import '../news_detail/news_detail_screen.dart';
import '../search/search_screen.dart';
import '../../widgets/ad_banner_widget.dart';
import '../../widgets/breaking_news_ticker.dart';
import '../../widgets/category_selector.dart';
import '../../widgets/news_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final YoutubePlayerController _youtubeController;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _youtubeController = YoutubePlayerController(
      initialVideoId: AppConstants.youtubeLiveVideoId,
      flags: const YoutubePlayerFlags(autoPlay: true, mute: false, isLive: true),
    );
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        context.read<NewsController>().fetchNextPage();
      }
    });
  }

  @override
  void dispose() {
    _youtubeController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final news = context.watch<NewsController>();
    final headlines = news.posts.take(5).map((e) => e.title).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nipun Bharat News'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SearchScreen()),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: news.refresh,
        child: ListView(
          controller: _scrollController,
          children: [
            BreakingNewsTicker(headlines: headlines),
            YoutubePlayer(controller: _youtubeController, showVideoProgressIndicator: true),
            CategorySelector(
              categories: AppConstants.categories,
              selected: news.selectedCategory,
              onSelect: news.setCategory,
            ),
            if (news.trending.isNotEmpty)
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text('Trending News', style: Theme.of(context).textTheme.titleLarge),
              ),
            ...news.trending.take(3).map(
                  (post) => ListTile(
                    leading: const Icon(Icons.trending_up, color: Colors.red),
                    title: Text(post.title, maxLines: 2, overflow: TextOverflow.ellipsis),
                  ),
                ),
            const AdBannerWidget(),
            ...List.generate(news.posts.length, (index) {
              final post = news.posts[index];
              return Column(
                children: [
                  NewsCard(
                    post: post,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => NewsDetailScreen(post: post)),
                    ),
                  ),
                  if (index % 5 == 4) const AdBannerWidget(),
                ],
              );
            }),
            if (news.loading)
              const Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: CircularProgressIndicator()),
              ),
          ],
        ),
      ),
    );
  }
}
