import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/colors.dart';
import '../constants/topics.dart';
import '../widgets/topic_card.dart';
import '../widgets/arrow_button.dart';

class PMTopicScreen extends StatefulWidget {
  const PMTopicScreen({super.key});

  @override
  State<PMTopicScreen> createState() => _PMTopicScreenState();
}

class _PMTopicScreenState extends State<PMTopicScreen>
    with SingleTickerProviderStateMixin {
  late List<Map<String, String>> _deck;
  int _idx = 0;
  late PageController _pageController;
  late AnimationController _fadeController;

  @override
  void initState() {
    super.initState();
    _deck = [...kTopics]..shuffle(Random());
    _pageController = PageController(viewportFraction: 0.88);
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
      value: 0,
    )..forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  void _shuffle() {
    setState(() {
      _deck = [...kTopics]..shuffle(Random());
      _idx = 0;
    });
    _pageController.jumpToPage(0);
    HapticFeedback.lightImpact();
  }

  void _prev() {
    if (_idx <= 0) return;
    _pageController.previousPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  void _next() {
    if (_idx >= _deck.length - 1) return;
    _pageController.nextPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF080808),
      body: FadeTransition(
        opacity: _fadeController,
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 24),
              const Text(
                '👑   PM ONLY   ·   주제 카드',
                style: TextStyle(
                  color: kGold,
                  fontSize: 13,
                  letterSpacing: 4,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Text(
                  '${_idx + 1}  /  ${_deck.length}',
                  key: ValueKey(_idx),
                  style: TextStyle(
                    color: Colors.white.withAlpha(77),
                    fontSize: 13,
                    letterSpacing: 1,
                  ),
                ),
              ),
              const SizedBox(height: 28),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _deck.length,
                  onPageChanged: (i) => setState(() => _idx = i),
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (_, i) {
                    return AnimatedScale(
                      scale: i == _idx ? 1.0 : 0.92,
                      duration: const Duration(milliseconds: 300),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 12,
                        ),
                        child: TopicCard(topic: _deck[i]),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              Text(
                '← 스와이프하거나 버튼으로 넘기기 →',
                style: TextStyle(
                  color: Colors.white.withAlpha(51),
                  fontSize: 12,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ArrowButton(
                    icon: Icons.chevron_left_rounded,
                    onTap: _idx > 0 ? _prev : null,
                  ),
                  const SizedBox(width: 40),
                  ArrowButton(
                    icon: Icons.chevron_right_rounded,
                    onTap: _idx < _deck.length - 1 ? _next : null,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              TextButton.icon(
                onPressed: _shuffle,
                icon: const Icon(
                  Icons.shuffle_rounded,
                  size: 16,
                  color: Colors.white38,
                ),
                label: const Text(
                  '카드 섞기',
                  style: TextStyle(color: Colors.white38, fontSize: 13),
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.only(bottom: 28),
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: kGold,
                    side: const BorderSide(color: kGold),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                  child: const Text(
                    '닫기',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
