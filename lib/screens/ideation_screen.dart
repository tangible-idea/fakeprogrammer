import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/colors.dart';
import '../constants/topics.dart';
import '../widgets/topic_card.dart';

class IdeationScreen extends StatefulWidget {
  const IdeationScreen({super.key});

  @override
  State<IdeationScreen> createState() => _IdeationScreenState();
}

class _IdeationScreenState extends State<IdeationScreen> {
  int _step = 0;
  bool _goingForward = true;
  String? _difficulty;
  String? _category;
  int _categoryIdx = 0;
  int _topicIdx = 0;
  List<String> _shuffledTopics = [];

  late final PageController _categoryController =
      PageController(viewportFraction: 0.72);
  late final PageController _topicController =
      PageController(viewportFraction: 0.80);

  @override
  void dispose() {
    _categoryController.dispose();
    _topicController.dispose();
    super.dispose();
  }

  void _selectDifficulty(String d) {
    HapticFeedback.lightImpact();
    setState(() {
      _difficulty = d;
      _categoryIdx = 0;
      _goingForward = true;
      _step = 1;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_categoryController.hasClients) _categoryController.jumpToPage(0);
    });
  }

  void _selectCategory() {
    final cats = kDifficultyCategories[_difficulty]!;
    final cat = cats[_categoryIdx];
    HapticFeedback.lightImpact();
    setState(() {
      _category = cat;
      _topicIdx = 0;
      _shuffledTopics = List.from(kTopicsByCategory[cat] ?? [])..shuffle(Random());
      _goingForward = true;
      _step = 2;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_topicController.hasClients) _topicController.jumpToPage(0);
    });
  }

  void _goBack() {
    HapticFeedback.lightImpact();
    setState(() {
      _goingForward = false;
      _step--;
    });
  }

  void _reshuffleTopics() {
    setState(() {
      _shuffledTopics = List.from(kTopicsByCategory[_category!] ?? [])
        ..shuffle(Random());
      _topicIdx = 0;
    });
    _topicController.jumpToPage(0);
    HapticFeedback.lightImpact();
  }

  // Breadcrumb title
  String get _title {
    switch (_step) {
      case 0:
        return 'IDEATION';
      case 1:
        return 'IDEATION  ›  $_difficulty';
      case 2:
        return 'IDEATION  ›  $_difficulty  ›  $_category';
      default:
        return 'IDEATION';
    }
  }

  Widget _buildStep() {
    switch (_step) {
      case 0:
        return _DifficultyStep(
          key: const ValueKey(0),
          onSelect: _selectDifficulty,
        );
      case 1:
        return _CategoryStep(
          key: const ValueKey(1),
          difficulty: _difficulty!,
          controller: _categoryController,
          currentIdx: _categoryIdx,
          onPageChanged: (i) => setState(() => _categoryIdx = i),
          onSelect: _selectCategory,
        );
      case 2:
        return _TopicStep(
          key: const ValueKey(2),
          category: _category!,
          topics: _shuffledTopics,
          controller: _topicController,
          currentIdx: _topicIdx,
          onPageChanged: (i) => setState(() => _topicIdx = i),
          onShuffle: _reshuffleTopics,
        );
      default:
        return const SizedBox();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kFelt,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 12, 8, 0),
              child: Row(
                children: [
                  // Back or spacer
                  if (_step > 0)
                    IconButton(
                      icon: Icon(Icons.arrow_back_ios_rounded,
                          color: kGold, size: 18),
                      onPressed: _goBack,
                    )
                  else
                    const SizedBox(width: 48),

                  // Breadcrumb
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      child: Text(
                        _title,
                        key: ValueKey(_title),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: kGold.withAlpha(200),
                          fontSize: 11,
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.w500,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),

                  // Close
                  IconButton(
                    icon: const Icon(Icons.close_rounded, color: Colors.white38),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),

            // Step content
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 280),
                transitionBuilder: (child, anim) {
                  final offsetBegin =
                      _goingForward ? const Offset(0.12, 0) : const Offset(-0.12, 0);
                  return SlideTransition(
                    position: Tween<Offset>(
                      begin: offsetBegin,
                      end: Offset.zero,
                    ).animate(CurvedAnimation(
                      parent: anim,
                      curve: Curves.easeOutCubic,
                    )),
                    child: FadeTransition(opacity: anim, child: child),
                  );
                },
                child: _buildStep(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  STEP 0 — DIFFICULTY
// ─────────────────────────────────────────────

class _DifficultyStep extends StatelessWidget {
  final Function(String) onSelect;

  const _DifficultyStep({super.key, required this.onSelect});

  static const _difficulties = [
    _DifficultyInfo('Beginner', Color(0xFF2ECC71), 'Food · Nature · Game · Internet · Cinema · Weird'),
    _DifficultyInfo('Intermediate', Color(0xFFF39C12), 'Language · Society · History · Music · Art · Economy'),
    _DifficultyInfo('Advanced', Color(0xFFE74C3C), 'Science · Tech · Philosophy · Math · Psychology · Space'),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Select Difficulty',
            style: TextStyle(
              color: Colors.white.withAlpha(160),
              fontSize: 16,
              fontWeight: FontWeight.w300,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 28),
          ..._difficulties.map((d) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _DifficultyCard(info: d, onTap: () => onSelect(d.label)),
              )),
        ],
      ),
    );
  }
}

class _DifficultyInfo {
  final String label;
  final Color color;
  final String preview;
  const _DifficultyInfo(this.label, this.color, this.preview);
}

class _DifficultyCard extends StatelessWidget {
  final _DifficultyInfo info;
  final VoidCallback onTap;

  const _DifficultyCard({required this.info, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: info.color.withAlpha(60)),
          color: info.color.withAlpha(10),
        ),
        child: Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: info.color,
                boxShadow: [
                  BoxShadow(color: info.color.withAlpha(120), blurRadius: 8),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    info.label,
                    style: TextStyle(
                      color: info.color,
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    info.preview,
                    style: TextStyle(
                      color: Colors.white.withAlpha(55),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded,
                color: info.color.withAlpha(100), size: 20),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  STEP 1 — CATEGORY
// ─────────────────────────────────────────────

class _CategoryStep extends StatelessWidget {
  final String difficulty;
  final PageController controller;
  final int currentIdx;
  final Function(int) onPageChanged;
  final VoidCallback onSelect;

  const _CategoryStep({
    super.key,
    required this.difficulty,
    required this.controller,
    required this.currentIdx,
    required this.onPageChanged,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final categories = kDifficultyCategories[difficulty]!;

    return Column(
      children: [
        const SizedBox(height: 20),

        // Counter
        Text(
          '${currentIdx + 1}  /  ${categories.length}',
          style: TextStyle(
            color: Colors.white.withAlpha(50),
            fontSize: 12,
            letterSpacing: 1,
          ),
        ),

        const SizedBox(height: 16),

        // Carousel
        Expanded(
          child: PageView.builder(
            controller: controller,
            itemCount: categories.length,
            onPageChanged: onPageChanged,
            physics: const BouncingScrollPhysics(),
            itemBuilder: (_, i) {
              final cat = categories[i];
              final isCurrent = i == currentIdx;
              return AnimatedScale(
                scale: isCurrent ? 1.0 : 0.88,
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOutCubic,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 12),
                  child: _CategoryCard(
                    category: cat,
                    isCurrent: isCurrent,
                  ),
                ),
              );
            },
          ),
        ),

        // Select button
        Padding(
          padding: const EdgeInsets.fromLTRB(32, 16, 32, 32),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onSelect,
              style: ElevatedButton.styleFrom(
                backgroundColor: kGold,
                foregroundColor: const Color(0xFF071407),
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
                elevation: 0,
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.3,
                ),
              ),
              child: Text(
                  'Select  ${kCategoryEmojis[categories[currentIdx]] ?? ''}  ${categories[currentIdx]}'),
            ),
          ),
        ),
      ],
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final String category;
  final bool isCurrent;

  const _CategoryCard({required this.category, required this.isCurrent});

  @override
  Widget build(BuildContext context) {
    final emoji = kCategoryEmojis[category] ?? '◈';
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        color: kFeltLight,
        border: Border.all(
          color: isCurrent ? kGold.withAlpha(180) : Colors.white.withAlpha(18),
          width: isCurrent ? 1.5 : 1,
        ),
        boxShadow: isCurrent
            ? [
                BoxShadow(
                  color: kGold.withAlpha(40),
                  blurRadius: 32,
                  spreadRadius: 2,
                ),
              ]
            : [],
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 52)),
            const SizedBox(height: 20),
            Text(
              category.toUpperCase(),
              style: TextStyle(
                color: isCurrent ? Colors.white : Colors.white.withAlpha(100),
                fontSize: 22,
                fontWeight: FontWeight.w700,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              '${kTopicsByCategory[category]?.length ?? 0} topics',
              style: TextStyle(
                color: (isCurrent ? kGold : Colors.white).withAlpha(80),
                fontSize: 13,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  STEP 2 — TOPIC
// ─────────────────────────────────────────────

class _TopicStep extends StatelessWidget {
  final String category;
  final List<String> topics;
  final PageController controller;
  final int currentIdx;
  final Function(int) onPageChanged;
  final VoidCallback onShuffle;

  const _TopicStep({
    super.key,
    required this.category,
    required this.topics,
    required this.controller,
    required this.currentIdx,
    required this.onPageChanged,
    required this.onShuffle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),

        // Counter
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 150),
          child: Text(
            '${currentIdx + 1}  /  ${topics.length}',
            key: ValueKey(currentIdx),
            style: TextStyle(
              color: Colors.white.withAlpha(50),
              fontSize: 12,
              letterSpacing: 1,
            ),
          ),
        ),

        const SizedBox(height: 16),

        // Carousel
        Expanded(
          child: PageView.builder(
            controller: controller,
            itemCount: topics.length,
            onPageChanged: onPageChanged,
            physics: const BouncingScrollPhysics(),
            itemBuilder: (_, i) {
              return AnimatedScale(
                scale: i == currentIdx ? 1.0 : 0.92,
                duration: const Duration(milliseconds: 250),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 12),
                  child: TopicCard(
                    topic: {'big': category, 'small': topics[i]},
                  ),
                ),
              );
            },
          ),
        ),

        // Swipe hint
        Padding(
          padding: const EdgeInsets.only(top: 14),
          child: Text(
            'swipe to browse',
            style: TextStyle(
              color: Colors.white.withAlpha(35),
              fontSize: 11,
              letterSpacing: 1,
            ),
          ),
        ),

        // Shuffle button
        TextButton.icon(
          onPressed: onShuffle,
          icon: Icon(Icons.shuffle_rounded,
              size: 15, color: kGold.withAlpha(150)),
          label: Text(
            'Shuffle',
            style: TextStyle(
              color: kGold.withAlpha(150),
              fontSize: 13,
            ),
          ),
        ),

        const SizedBox(height: 20),
      ],
    );
  }
}
