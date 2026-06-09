// lib/screens/sign_detail_screen.dart
import 'package:flutter/material.dart';
import '../models/sign.dart';

class SignDetailScreen extends StatefulWidget {
  final Sign sign;
  final bool isBookmarked;
  final VoidCallback onBookmarkToggle;

  const SignDetailScreen({
    super.key,
    required this.sign,
    required this.isBookmarked,
    required this.onBookmarkToggle,
  });

  @override
  State<SignDetailScreen> createState() => _SignDetailScreenState();
}

class _SignDetailScreenState extends State<SignDetailScreen> {
  late bool _bookmarked;

  @override
  void initState() {
    super.initState();
    _bookmarked = widget.isBookmarked;
  }

  Color get _categoryColor {
    switch (widget.sign.category) {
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
    final s = widget.sign;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A1A),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(
              _bookmarked ? Icons.bookmark_rounded : Icons.bookmark_outline_rounded,
              color: _bookmarked ? const Color(0xFF6C63FF) : Colors.white54,
            ),
            onPressed: () {
              setState(() => _bookmarked = !_bookmarked);
              widget.onBookmarkToggle();
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero emoji display
            Center(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 40),
                decoration: BoxDecoration(
                  color: _categoryColor.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: _categoryColor.withOpacity(0.2)),
                ),
                child: Column(
                  children: [
                    Text(s.gestureEmoji, style: const TextStyle(fontSize: 80)),
                    const SizedBox(height: 16),
                    Text(s.word,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.5)),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                      decoration: BoxDecoration(
                        color: _categoryColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(s.category,
                          style: TextStyle(
                              color: _categoryColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w700)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 28),

            // How to sign section
            _sectionLabel('✋ How to Sign'),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A2E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                s.gestureDescription,
                style: TextStyle(
                    color: Colors.white.withOpacity(0.85),
                    fontSize: 15,
                    height: 1.8),
              ),
            ),
            const SizedBox(height: 24),

            // Usage example section
            _sectionLabel('💬 When to Use'),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A2E),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: _categoryColor.withOpacity(0.2)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('💡', style: const TextStyle(fontSize: 20)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      s.usageExample,
                      style: TextStyle(
                          color: Colors.white.withOpacity(0.75),
                          fontSize: 14,
                          height: 1.6),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Practice tip
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF6C63FF).withOpacity(0.08),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                    color: const Color(0xFF6C63FF).withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  const Text('🔄', style: TextStyle(fontSize: 22)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Practice Tip',
                            style: TextStyle(
                                color: Color(0xFF6C63FF),
                                fontWeight: FontWeight.w700,
                                fontSize: 13)),
                        const SizedBox(height: 4),
                        Text(
                          'Practice this sign slowly in front of a mirror. Repeat it 5–10 times until the hand shape feels natural.',
                          style: TextStyle(
                              color: Colors.white.withOpacity(0.5),
                              fontSize: 12,
                              height: 1.5),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _sectionLabel(String text) {
    return Text(text,
        style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w700));
  }
}
