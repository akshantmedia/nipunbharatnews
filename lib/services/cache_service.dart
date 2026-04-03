import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/news_article.dart';

class CacheService {
  static const String _cacheKey = 'news_cache';
  static const String _bookmarkKey = 'bookmarks';

  Future<void> cacheNews(List<NewsArticle> articles) async {
    final prefs = await SharedPreferences.getInstance();
    final payload = articles.map((e) => e.toJson()).toList();
    await prefs.setString(_cacheKey, jsonEncode(payload));
  }

  Future<List<NewsArticle>> getCachedNews() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_cacheKey);
    if (raw == null) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => NewsArticle.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<Set<int>> getBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_bookmarkKey) ?? [])
        .map(int.parse)
        .toSet();
  }

  Future<void> toggleBookmark(int articleId) async {
    final prefs = await SharedPreferences.getInstance();
    final current = await getBookmarks();
    if (current.contains(articleId)) {
      current.remove(articleId);
    } else {
      current.add(articleId);
    }
    await prefs.setStringList(
      _bookmarkKey,
      current.map((e) => e.toString()).toList(),
    );
  }
}
