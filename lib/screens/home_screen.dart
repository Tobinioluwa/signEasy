// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import '../data/signs_data.dart';
import '../models/sign.dart';
import '../services/bookmark_service.dart';
import 'sign_detail_screen.dart';
import 'bookmarks_screen.dart';
import 'about_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _bookmarkService = BookmarkService();
  Set<String> _bookmarks = {};
  String _selectedCategory = 'All';
  String _query = '';

  @override
  void initState() {
    super.initState();
    _loadBookmarks();
  }

  Future<void> _loadBookmarks() async {
    final b = await _bookmarkService.loadBookmarks();
    setState(() => _bookmarks = b);
  }

  Future<void> _toggleBookmark(String id) async {
    await _bookmarkService.toggleBookmark(id);
    _loadBookmarks();
  }

  List<Sign> get _filteredSigns {
    return kSigns.where((s) {
      final matchCat = _selectedCategory == 'All' || s.category == _selectedCategory;
      final matchQuery = _query.isEmpty ||
          s.word.toLowerCase().contains(_query.toLowerCase());
      return matchCat && matchQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final signs = _filteredSigns;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A1A),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            _buildSearchBar(),
            _buildCategoryChips(),
            Expanded(
              child: signs.isEmpty
                  ? _buildEmpty()
                  : GridView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.85,
                      ),
                      itemCount: signs.length,
                      itemBuilder: (_, i) => _SignCard(
                        sign: signs[i],
                        isBookmarked: _bookmarks.contains(signs[i].id),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => SignDetailScreen(
                              sign: signs[i],
                              isBookmarked: _bookmarks.contains(signs[i].id),
                              onBookmarkToggle: () => _toggleBookmark(signs[i].id),
                            ),
                          ),
                        ),
                        onBookmark: () => _toggleBookmark(signs[i].id),
                      ),
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BookmarksScreen(
                bookmarkedIds: _bookmarks,
                onToggle: _toggleBookmark,
              ),
            ),
          );
          _loadBookmarks();
        },
        backgroundColor: const Color(0xFF6C63FF),
        child: const Icon(Icons.bookmark_rounded, color: Colors.white),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('🤟 SignEasy',
                    style: TextStyle(
                        color: Color(0xFF6C63FF),
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 2)),
                const Text('Learn NSL',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w800)),
                Text('Nigerian Sign Language',
                    style: TextStyle(
                        color: Colors.white.withOpacity(0.4), fontSize: 13)),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.info_outline, color: Colors.white.withOpacity(0.5)),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AboutScreen()),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A2E),
          borderRadius: BorderRadius.circular(16),
        ),
        child: TextField(
          onChanged: (v) => setState(() => _query = v),
          style: const TextStyle(color: Colors.white, fontSize: 15),
          decoration: InputDecoration(
            hintText: 'Search any word or phrase...',
            hintStyle:
                TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 15),
            prefixIcon: Icon(Icons.search, color: Colors.white.withOpacity(0.3)),
            border: InputBorder.none,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChips() {
    return SizedBox(
      height: 42,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: kCategories.length,
        itemBuilder: (_, i) {
          final cat = kCategories[i];
          final selected = _selectedCategory == cat;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(cat,
                  style: TextStyle(
                      color: selected ? Colors.white : Colors.white.withOpacity(0.5),
                      fontWeight: FontWeight.w600,
                      fontSize: 12)),
              selected: selected,
              selectedColor: const Color(0xFF6C63FF),
              backgroundColor: const Color(0xFF1A1A2E),
              onSelected: (_) => setState(() => _selectedCategory = cat),
              side: BorderSide.none,
            ),
          );
        },
      ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('🤷', style: TextStyle(fontSize: 56, color: Colors.white.withOpacity(0.1))),
          const SizedBox(height: 16),
          Text('No signs found',
              style: TextStyle(
                  color: Colors.white.withOpacity(0.3),
                  fontSize: 16,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _SignCard extends StatelessWidget {
  final Sign sign;
  final bool isBookmarked;
  final VoidCallback onTap;
  final VoidCallback onBookmark;

  const _SignCard({
    required this.sign,
    required this.isBookmarked,
    required this.onTap,
    required this.onBookmark,
  });

  Color get _categoryColor {
    switch (sign.category) {
      case 'Greetings': return const Color(0xFF4CAF50);
      case 'Emergency': return const Color(0xFFFF5252);
      case 'Market': return const Color(0xFFFFD166);
      case 'School': return const Color(0xFF4FC3F7);
      case 'Health': return const Color(0xFFFF80AB);
      case 'Alphabet': return const Color(0xFF6C63FF);
      default: return const Color(0xFF6C63FF);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A2E),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: _categoryColor.withOpacity(0.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: _categoryColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(sign.category,
                      style: TextStyle(
                          color: _categoryColor,
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5)),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: onBookmark,
                  child: Icon(
                    isBookmarked ? Icons.bookmark_rounded : Icons.bookmark_outline_rounded,
                    color: isBookmarked ? const Color(0xFF6C63FF) : Colors.white24,
                    size: 20,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(sign.gestureEmoji, style: const TextStyle(fontSize: 40)),
            const SizedBox(height: 8),
            Text(sign.word,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w800)),
            const SizedBox(height: 4),
            Text(
              sign.gestureDescription,
              style: TextStyle(
                  color: Colors.white.withOpacity(0.4),
                  fontSize: 10,
                  height: 1.4),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
