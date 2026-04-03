import 'package:hive/hive.dart';

import '../models/news_post_model.dart';

class BookmarkLocalService {
  static const String _boxName = 'bookmarks';

  Future<Box<dynamic>> _box() async => Hive.openBox<dynamic>(_boxName);

  Future<List<NewsPostModel>> getBookmarks() async {
    final Box<dynamic> box = await _box();
    return box.values
        .map((dynamic e) => NewsPostModel.fromCache(e as Map<dynamic, dynamic>))
        .toList(growable: false);
  }

  Future<void> toggleBookmark(NewsPostModel post) async {
    final Box<dynamic> box = await _box();
    if (box.containsKey(post.id)) {
      await box.delete(post.id);
    } else {
      await box.put(post.id, post.toJson());
    }
  }

  Future<bool> isBookmarked(int id) async {
    final Box<dynamic> box = await _box();
    return box.containsKey(id);
  }
}
