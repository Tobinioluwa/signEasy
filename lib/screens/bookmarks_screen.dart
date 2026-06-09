// lib/screens/bookmarks_screen.dart
import 'package:flutter/material.dart';
import '../data/signs_data.dart';
import '../models/sign.dart';
import 'sign_detail_screen.dart';

class BookmarksScreen extends StatefulWidget {
  final Set<String> bookmarkedIds;
  final Future<void> Function(String) onToggle;

  const BookmarksScreen({
    super.key,
    required this.bookmarkedIds,
    required this.onToggle,
  });

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  late Set<String> _ids;

  @override
  void initState() {
    super.initState();
    _ids = Set.from(widget.bookmarkedIds);
  }

  List<Sign> get _bookmarked =>
      kSigns.where((s) => _ids.contains(s.id)).toList();

  @override
  Widget build(BuildContext context) {
    final signs = _bookmarked;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A1A),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Saved Signs',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
      ),
      body: signs.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.bookmark_outline_rounded,
                      size: 64, color: Colors.white.withOpacity(0.1)),
                  const SizedBox(height: 16),
                  Text('No saved signs yet',
                      style: TextStyle(
                          color: Colors.white.withOpacity(0.3),
                          fontSize: 16,
                          fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  Text('Tap the bookmark icon on any sign to save it',
                      style: TextStyle(
                          color: Colors.white.withOpacity(0.2), fontSize: 13)),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: signs.length,
              itemBuilder: (_, i) {
                final s = signs[i];
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SignDetailScreen(
                          sign: s,
                          isBookmarked: true,
                          onBookmarkToggle: () async {
                            await widget.onToggle(s.id);
                            setState(() => _ids.remove(s.id));
                          },
                        ),
                      ),
                    ),
                    tileColor: const Color(0xFF1A1A2E),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                    leading: Text(s.gestureEmoji,
                        style: const TextStyle(fontSize: 28)),
                    title: Text(s.word,
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 15)),
                    subtitle: Text(s.category,
                        style: TextStyle(
                            color: Colors.white.withOpacity(0.4),
                            fontSize: 12)),
                    trailing: IconButton(
                      icon: const Icon(Icons.bookmark_rounded,
                          color: Color(0xFF6C63FF)),
                      onPressed: () async {
                        await widget.onToggle(s.id);
                        setState(() => _ids.remove(s.id));
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
