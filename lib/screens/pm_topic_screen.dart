import 'package:flutter/material.dart';
import '../constants/colors.dart';
import 'ideation_screen.dart';
import 'discussion_screen.dart';

class PMTopicScreen extends StatelessWidget {
  const PMTopicScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kFelt,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 16, 8, 0),
              child: Row(
                children: [
                  const SizedBox(width: 48),
                  Expanded(
                    child: Text(
                      '👑  PM ONLY',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: kGold,
                        fontSize: 13,
                        letterSpacing: 3,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded, color: Colors.white38),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _MenuCard(
                      emoji: '💡',
                      title: 'Ideation',
                      subtitle: 'Pick a topic card by difficulty & category',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const IdeationScreen()),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _MenuCard(
                      emoji: '⏱',
                      title: 'Discussion',
                      subtitle: 'Set a countdown timer for the debate',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const DiscussionScreen()),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final String emoji;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _MenuCard({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: kGold.withAlpha(55)),
          color: kGold.withAlpha(8),
        ),
        child: Row(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 34)),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.white.withAlpha(80),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: kGold.withAlpha(100), size: 22),
          ],
        ),
      ),
    );
  }
}
