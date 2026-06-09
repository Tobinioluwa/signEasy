// lib/screens/about_screen.dart
import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A1A),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('About SignEasy',
            style: TextStyle(color: Colors.white)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 16),
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: const Color(0xFF6C63FF),
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                      color: const Color(0xFF6C63FF).withOpacity(0.4),
                      blurRadius: 30,
                      spreadRadius: 5),
                ],
              ),
              child: const Center(
                child: Text('🤟', style: TextStyle(fontSize: 50)),
              ),
            ),
            const SizedBox(height: 20),
            const Text('SignEasy',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            Text('Version 1.0.0',
                style:
                    TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 14)),
            const SizedBox(height: 8),
            Text('Nigerian Sign Language Translator',
                style: TextStyle(
                    color: Colors.white.withOpacity(0.5), fontSize: 13),
                textAlign: TextAlign.center),
            const SizedBox(height: 32),
            _missionCard(),
            const SizedBox(height: 16),
            _featureCard('🗂️', 'Categorised Phrases',
                'Greetings, Emergency, Market, School and Health phrases covering everyday Nigerian life.'),
            const SizedBox(height: 10),
            _featureCard('🔤', 'Full A–Z Alphabet',
                'Complete fingerspelling guide with step-by-step hand descriptions for every letter.'),
            const SizedBox(height: 10),
            _featureCard('🔍', 'Instant Search',
                'Search any word or phrase across all categories at once.'),
            const SizedBox(height: 10),
            _featureCard('⭐', 'Bookmarks',
                'Save your most-used signs for quick access without scrolling.'),
            const SizedBox(height: 10),
            _featureCard('📴', '100% Offline',
                'No internet connection required. Works anywhere, anytime.'),
            const SizedBox(height: 36),
            _creditsCard(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _missionCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF6C63FF).withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border:
            Border.all(color: const Color(0xFF6C63FF).withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Our Mission',
              style: TextStyle(
                  color: Color(0xFF6C63FF),
                  fontWeight: FontWeight.w700,
                  fontSize: 14)),
          const SizedBox(height: 8),
          Text(
            'SignEasy was built to bridge the communication gap between the Deaf community and hearing individuals in Nigeria. By making Nigerian Sign Language accessible to everyone, we hope to build a more inclusive society.',
            style: TextStyle(
                color: Colors.white.withOpacity(0.65),
                fontSize: 13,
                height: 1.6),
          ),
        ],
      ),
    );
  }

  Widget _featureCard(String emoji, String title, String desc) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: const Color(0xFF1A1A2E),
          borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 26)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 14)),
                const SizedBox(height: 4),
                Text(desc,
                    style: TextStyle(
                        color: Colors.white.withOpacity(0.4),
                        fontSize: 12,
                        height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _creditsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
            color: const Color(0xFF6C63FF).withOpacity(0.3), width: 1),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFF6C63FF).withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text('CREDITS',
                style: TextStyle(
                    color: Color(0xFF6C63FF),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2)),
          ),
          const SizedBox(height: 16),
          const Text('Made by',
              style: TextStyle(color: Colors.white54, fontSize: 14)),
          const SizedBox(height: 6),
          const Text('Israel Olukayode',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3)),
          const SizedBox(height: 6),
          Text('For the Deaf and Hard of Hearing community in Nigeria',
              style: TextStyle(
                  color: Colors.white.withOpacity(0.4),
                  fontSize: 12),
              textAlign: TextAlign.center),
          const SizedBox(height: 14),
          Divider(color: Colors.white.withOpacity(0.07)),
          const SizedBox(height: 12),
          Text('Built with Flutter & Dart',
              style:
                  TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 13)),
          const SizedBox(height: 4),
          Text(
              '© ${DateTime.now().year} Israel Olukayode. All rights reserved.',
              style: TextStyle(
                  color: Colors.white.withOpacity(0.25), fontSize: 11),
              textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
