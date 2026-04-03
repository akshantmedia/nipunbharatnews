import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../../../core/constants/app_constants.dart';
import '../../controllers/news_controller.dart';
import '../../widgets/ad_banner_widget.dart';
import '../../widgets/breaking_ticker.dart';
import '../../widgets/category_chips.dart';
import '../../widgets/news_card.dart';
import '../details/news_details_screen.dart';
import '../search/search_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late final YoutubePlayerController _ytController;
  final ScrollController _scroll = ScrollController();
  String _selectedCategory = 'All';

  @override
  void initState() {
    super.initState();
    _ytController = YoutubePlayerController(
      initialVideoId: AppConstants.youtubeLiveVideoId,
      flags: const YoutubePlayerFlags(autoPlay: true, mute: false, isLive: true),
    );

    _scroll.addListener(() {
      if (_scroll.position.pixels >= _scroll.position.maxScrollExtent - 200) {
        ref.read(newsControllerProvider.notifier).fetchMore();
      }
    });
  }

  @override
  void dispose() {
    _ytController.dispose();
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final NewsState state = ref.watch(newsControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nipun Bharat News'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const SearchScreen())),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.read(newsControllerProvider.notifier).refresh(),
        child: ListView(
          controller: _scroll,
          padding: const EdgeInsets.all(12),
          children: <Widget>[
            BreakingTicker(headlines: state.items.take(6).map((e) => e.title).toList()),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: YoutubePlayer(controller: _ytController, showVideoProgressIndicator: true),
            ),
            const SizedBox(height: 12),
            CategoryChips(
              categories: AppConstants.defaultCategories,
              selected: _selectedCategory,
              onTap: (String c) {
                setState(() => _selectedCategory = c);
                ref.read(newsControllerProvider.notifier).refresh(category: c == 'All' ? null : c);
              },
            ),
            const SizedBox(height: 16),
            Text('Trending News', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            SizedBox(
              height: 120,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: state.trending.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, int i) => Container(
                  width: 260,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(state.trending[i].title, maxLines: 3, overflow: TextOverflow.ellipsis),
                ),
              ),
            ),
            const SizedBox(height: 16),
            for (int i = 0; i < state.items.length; i++) ...<Widget>[
              if (i % 4 == 0) const Center(child: AdBannerWidget()),
              NewsCard(
                post: state.items[i],
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => NewsDetailsScreen(post: state.items[i]),
                  ),
                ),
              ),
            ],
            if (state.loading) const Center(child: Padding(padding: EdgeInsets.all(16), child: CircularProgressIndicator())),
          ],
        ),
      ),
    );
  }
}
