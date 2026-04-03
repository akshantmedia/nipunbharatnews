import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/models/news_post_model.dart';
import '../../controllers/news_controller.dart';
import '../../widgets/news_card.dart';
import '../news_detail/news_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  List<NewsPost> _results = [];
  bool _loading = false;

  Future<void> _search() async {
    setState(() => _loading = true);
    _results = await context.read<NewsController>().search(_controller.text.trim());
    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search News')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(hintText: 'Search keyword...'),
                    onSubmitted: (_) => _search(),
                  ),
                ),
                IconButton(onPressed: _search, icon: const Icon(Icons.search)),
              ],
            ),
          ),
          if (_loading) const LinearProgressIndicator(),
          Expanded(
            child: ListView.builder(
              itemCount: _results.length,
              itemBuilder: (_, i) => NewsCard(
                post: _results[i],
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => NewsDetailScreen(post: _results[i])),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
