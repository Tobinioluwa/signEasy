// lib/services/bookmark_service.dart
import 'package:shared_preferences/shared_preferences.dart';

class BookmarkService {
  static const _key = 'bookmarked_signs';

  Future<Set<String>> loadBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_key) ?? []).toSet();
  }

  Future<void> toggleBookmark(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final bookmarks = (prefs.getStringList(_key) ?? []).toSet();
    if (bookmarks.contains(id)) {
      bookmarks.remove(id);
    } else {
      bookmarks.add(id);
    }
    await prefs.setStringList(_key, bookmarks.toList());
  }

  Future<bool> isBookmarked(String id) async {
    final bookmarks = await loadBookmarks();
    return bookmarks.contains(id);
  }
}
