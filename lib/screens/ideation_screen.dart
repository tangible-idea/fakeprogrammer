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
  // Step 0: difficulty, Step 1: category+topics, Step 2: topic detail
  int _step = 0;
  bool _goingForward = true;
  String? _difficulty;
  String? _selectedTopic;
  int _categoryIdx = 0;

  late final PageController _categoryController =
      PageController(viewportFraction: 0.26, initialPage: 0);

  @override
  void dispose() {
    _categoryController.dispose();
    super.dispose();
  }

  List<String> get _categories =>
      _difficulty != null ? kDifficultyCategories[_difficulty]! : [];

  String get _currentCategory =>
      _categories.isNotEmpty ? _categories[_categoryIdx] : '';

  List<String> get _currentTopics =>
      _currentCategory.isNotEmpty
          ? (kTopicsByCategory[_currentCategory] ?? [])
          : [];

  String get _title {
    if (_step == 0) return 'IDEATION';
    if (_difficulty == null) return 'IDEATION';
    return 'IDEATION  ›  $_difficulty  ›  $_currentCategory';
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

  void _selectTopic(String topic) {
    HapticFeedback.lightImpact();
    setState(() {
      _selectedTopic = topic;
      _goingForward = true;
      _step = 2;
    });
  }

  void _goBack() {
    HapticFeedback.lightImpact();
    setState(() {
      _goingForward = false;
      _step--;
    });
  }

  Widget _buildStep() {
    switch (_step) {
      case 0:
        return _DifficultyStep(
          key: const ValueKey(0),
          onSelect: _selectDifficulty,
        );
      case 1:
        return _CategoryTopicsStep(
          key: ValueKey('cat_$_difficulty'),
          difficulty: _difficulty!,
          controller: _categoryController,
          currentIdx: _categoryIdx,
          topics: _currentTopics,
          onPageChanged: (i) => setState(() => _categoryIdx = i),
          onTopicTap: _selectTopic,
        );
      case 2:
        return _TopicDetailStep(
          key: ValueKey('detail_$_selectedTopic'),
          category: _currentCategory,
          topic: _selectedTopic!,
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
                  if (_step > 0)
                    IconButton(
                      icon: Icon(Icons.arrow_back_ios_rounded,
                          color: kGold, size: 18),
                      onPressed: _goBack,
                    )
                  else
                    const SizedBox(width: 48),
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
                  IconButton(
                    icon: const Icon(Icons.close_rounded,
                        color: Colors.white38),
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
                  final begin = _goingForward
                      ? const Offset(0.1, 0)
                      : const Offset(-0.1, 0);
                  return SlideTransition(
                    position: Tween<Offset>(begin: begin, end: Offset.zero)
                        .animate(CurvedAnimation(
                            parent: anim, curve: Curves.easeOutCubic)),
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
    _DifficultyInfo('Beginner', Color(0xFF2ECC71),
        'Food · Nature · Game · Internet · Cinema · Weird'),
    _DifficultyInfo('Intermediate', Color(0xFFF39C12),
        'Language · Society · History · Music · Art · Economy'),
    _DifficultyInfo('Advanced', Color(0xFFE74C3C),
        'Science · Tech · Philosophy · Math · Psychology · Space'),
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
                  Text(info.label,
                      style: TextStyle(
                          color: info.color,
                          fontSize: 17,
                          fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text(info.preview,
                      style: TextStyle(
                          color: Colors.white.withAlpha(55), fontSize: 12)),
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
//  STEP 1 — CATEGORY CAROUSEL + TOPIC GRID
// ─────────────────────────────────────────────

class _CategoryTopicsStep extends StatelessWidget {
  final String difficulty;
  final PageController controller;
  final int currentIdx;
  final List<String> topics;
  final Function(int) onPageChanged;
  final Function(String) onTopicTap;

  const _CategoryTopicsStep({
    super.key,
    required this.difficulty,
    required this.controller,
    required this.currentIdx,
    required this.topics,
    required this.onPageChanged,
    required this.onTopicTap,
  });

  @override
  Widget build(BuildContext context) {
    final categories = kDifficultyCategories[difficulty]!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),

        // Section label
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            'CATEGORY',
            style: TextStyle(
              color: kGold.withAlpha(140),
              fontSize: 10,
              letterSpacing: 3,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 10),

        // Category carousel — small cards, ~5 visible
        SizedBox(
          height: 92,
          child: PageView.builder(
            controller: controller,
            itemCount: categories.length,
            onPageChanged: onPageChanged,
            physics: const BouncingScrollPhysics(),
            itemBuilder: (_, i) {
              final isSelected = i == currentIdx;
              return AnimatedScale(
                scale: isSelected ? 1.0 : 0.88,
                duration: const Duration(milliseconds: 200),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: _SmallCategoryCard(
                    category: categories[i],
                    isSelected: isSelected,
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 24),

        // Section label
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Text(
                'TOPICS',
                style: TextStyle(
                  color: kGold.withAlpha(140),
                  fontSize: 10,
                  letterSpacing: 3,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${topics.length}',
                style: TextStyle(
                  color: Colors.white.withAlpha(40),
                  fontSize: 10,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Topic grid
        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: Align(
              key: ValueKey(categories[currentIdx]),
              alignment: Alignment.topCenter,
              child: _TopicGrid(
                topics: topics,
                onTap: onTopicTap,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SmallCategoryCard extends StatelessWidget {
  final String category;
  final bool isSelected;

  const _SmallCategoryCard(
      {required this.category, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    final emoji = kCategoryEmojis[category] ?? '◈';
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: isSelected ? kGold.withAlpha(12) : kFeltLight.withAlpha(180),
        border: Border.all(
          color: isSelected ? kGold.withAlpha(180) : Colors.white.withAlpha(18),
          width: isSelected ? 1.5 : 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 6),
          Text(
            category,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.white.withAlpha(80),
              fontSize: 11,
              fontWeight:
                  isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _TopicGrid extends StatelessWidget {
  final List<String> topics;
  final Function(String) onTap;

  const _TopicGrid({super.key, required this.topics, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
      child: GridView.count(
        crossAxisCount: 3,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 1.6,
        children: topics
            .map((t) => GestureDetector(
                  onTap: () => onTap(t),
                  child: _TopicChip(topic: t),
                ))
            .toList(),
      ),
    );
  }
}

class _TopicChip extends StatelessWidget {
  final String topic;
  const _TopicChip({required this.topic});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: kFeltLight,
        border: Border.all(color: kGold.withAlpha(45)),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Text(
            topic,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11.5,
              fontWeight: FontWeight.w400,
              height: 1.3,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  STEP 2 — TOPIC DETAIL
// ─────────────────────────────────────────────

class _TopicDetailStep extends StatelessWidget {
  final String category;
  final String topic;

  const _TopicDetailStep({
    super.key,
    required this.category,
    required this.topic,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      child: TopicCard(topic: {'big': category, 'small': topic}),
    );
  }
}
