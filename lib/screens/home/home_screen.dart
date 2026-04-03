import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../../controllers/providers.dart';
import '../../core/constants/app_constants.dart';
import '../../models/news_article.dart';
import '../../widgets/ad_banner_widget.dart';
import '../../widgets/breaking_news_ticker.dart';
import '../../widgets/category_bar.dart';
import '../../widgets/news_card.dart';
import '../../widgets/trending_section.dart';
import '../news/news_detail_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  late final YoutubePlayerController _youtubeController;

  @override
  void initState() {
    super.initState();
    _youtubeController = YoutubePlayerController(
      initialVideoId: AppConstants.defaultLiveVideoId,
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
      ),
    );

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 300) {
        ref.read(newsControllerProvider.notifier).loadMore();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _youtubeController.dispose();
    super.dispose();
  }

  void _openDetails(NewsArticle article) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => NewsDetailScreen(article: article)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(newsControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nipun Bharat News'),
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.read(newsControllerProvider.notifier).refresh(),
        child: ListView.builder(
          controller: _scrollController,
          itemCount: state.news.length + 6,
          itemBuilder: (_, index) {
            if (index == 0) {
              final breaking = state.news.take(6).map((e) => e.title).toList();
              return BreakingNewsTicker(headlines: breaking);
            }
            if (index == 1) {
              return YoutubePlayer(controller: _youtubeController);
            }
            if (index == 2) {
              return Padding(
                padding: const EdgeInsets.all(8),
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Search news...',
                    prefixIcon: Icon(Icons.search),
                  ),
                  onSubmitted: (value) =>
                      ref.read(newsControllerProvider.notifier).setSearch(value),
                ),
              );
            }
            if (index == 3) {
              return CategoryBar(
                categories: state.categories,
                selected: state.selectedCategoryId,
                onSelected: (id) => ref.read(newsControllerProvider.notifier).setCategory(id),
              );
            }
            if (index == 4) {
              return TrendingSection(
                articles: ref.read(newsControllerProvider.notifier).trendingNews(),
                onTap: _openDetails,
              );
            }
            if (index == 5) {
              return const AdBannerWidget();
            }

            final articleIndex = index - 6;
            if (articleIndex < state.news.length) {
              return NewsCard(
                article: state.news[articleIndex],
                onTap: () => _openDetails(state.news[articleIndex]),
              );
            }
            if (state.loading) {
              return const Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
