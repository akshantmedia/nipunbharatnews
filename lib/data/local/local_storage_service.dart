import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/news_post_model.dart';

class LocalStorageService {
  static const _bookmarksKey = 'bookmarks';
  static const _offlineKey = 'offline_posts';
  static const _onboardingDoneKey = 'onboarding_done';

  Future<void> setOnboardingDone(bool value) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setBool(_onboardingDoneKey, value);
  }

  Future<bool> isOnboardingDone() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getBool(_onboardingDoneKey) ?? false;
  }

  Future<void> saveBookmarks(List<int> ids) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setStringList(_bookmarksKey, ids.map((e) => '$e').toList());
  }

  Future<List<int>> readBookmarks() async {
    final pref = await SharedPreferences.getInstance();
    return (pref.getStringList(_bookmarksKey) ?? [])
        .map(int.parse)
        .toList(growable: false);
  }

  Future<void> cacheOfflinePosts(List<NewsPost> posts) async {
    final pref = await SharedPreferences.getInstance();
    final encoded = posts.map((e) => jsonEncode(e.toMap())).toList();
    await pref.setStringList(_offlineKey, encoded);
  }

  Future<List<NewsPost>> readOfflinePosts() async {
    final pref = await SharedPreferences.getInstance();
    return (pref.getStringList(_offlineKey) ?? [])
        .map((e) => NewsPost.fromMap(jsonDecode(e) as Map<String, dynamic>))
        .toList();
  }
}
