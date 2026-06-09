// lib/models/sign.dart

class Sign {
  final String id;
  final String word;
  final String category;
  final String gestureEmoji;
  final String gestureDescription;
  final String usageExample;
  final bool isAlphabet;

  const Sign({
    required this.id,
    required this.word,
    required this.category,
    required this.gestureEmoji,
    required this.gestureDescription,
    required this.usageExample,
    this.isAlphabet = false,
  });
}
