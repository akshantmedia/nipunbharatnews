import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../controllers/news_controller.dart';
import '../../widgets/news_card.dart';
import '../details/news_details_screen.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController _query = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(newsControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Search News')),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _query,
              decoration: InputDecoration(
                hintText: 'Search by keyword',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () => ref.read(newsControllerProvider.notifier).refresh(search: _query.text.trim()),
                ),
              ),
              onSubmitted: (String value) => ref.read(newsControllerProvider.notifier).refresh(search: value.trim()),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: state.items.length,
              itemBuilder: (_, int i) => NewsCard(
                post: state.items[i],
                onTap: () => Navigator.of(context)
                    .push(MaterialPageRoute<void>(builder: (_) => NewsDetailsScreen(post: state.items[i]))),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
