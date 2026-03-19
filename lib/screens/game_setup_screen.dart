import 'dart:math' show min, pi, cos, sin;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/colors.dart';
import '../models/player.dart';
import '../widgets/felt_texture_painter.dart';
import '../widgets/player_circle_widget.dart';
import '../widgets/counter_row.dart';
import '../widgets/gold_button.dart';
import '../widgets/property_dialog.dart';
import 'ideation_screen.dart';
import 'discussion_screen.dart';

enum _TableShape { rectangle, doubleRectangle, circle }

class GameSetupScreen extends StatefulWidget {
  const GameSetupScreen({super.key});

  @override
  State<GameSetupScreen> createState() => _GameSetupScreenState();
}

class _GameSetupScreenState extends State<GameSetupScreen>
    with SingleTickerProviderStateMixin {
  final List<Player> _players = [];
  int _idCounter = 0;
  bool _gameMode = false;
  bool _initialized = false;
  _TableShape _tableShape = _TableShape.rectangle;
  bool _pmOpen = false;
  late final AnimationController _fabController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 300),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _initialized = true;
      _initPlayers(5);
    }
  }

  @override
  void dispose() {
    _fabController.dispose();
    super.dispose();
  }

  void _initPlayers(int count) {
    final size = MediaQuery.of(context).size;
    final cx = size.width / 2;
    final cy = size.height / 2;
    final radius = min(size.width, size.height) * 0.30;
    _players.clear();
    for (int i = 0; i < count; i++) {
      final angle = (2 * pi * i / count) - pi / 2;
      _players.add(Player(
        id: ++_idCounter,
        position: Offset(
          cx + radius * cos(angle) - 35,
          cy + radius * sin(angle) - 35,
        ),
        color: kPlayerColors[i % kPlayerColors.length],
      ));
    }
  }

  void _addPlayer() {
    if (_players.length >= 10) return;
    final size = MediaQuery.of(context).size;
    final cx = size.width / 2 - 35;
    final cy = size.height / 2 - 35;
    final used = _players.map((p) => p.color).toSet();
    final color = kPlayerColors.firstWhere(
      (c) => !used.contains(c),
      orElse: () => kPlayerColors[_players.length % kPlayerColors.length],
    );
    setState(() {
      _players.add(Player(
        id: ++_idCounter,
        position: Offset(cx, cy),
        color: color,
      ));
    });
  }

  void _removePlayer() {
    if (_players.length <= 4) return;
    setState(() => _players.removeLast());
  }

  void _showPropertyDialog(Player player) {
    showDialog(
      context: context,
      builder: (_) => PropertyDialog(
        player: player,
        players: _players,
        onChanged: () => setState(() {}),
        isGameMode: _gameMode,
      ),
    );
  }

  void _fillGrass(Player player) {
    if (player.hearts >= 5) return;
    setState(() => player.hearts++);
  }

  void _startGame() {
    setState(() {
      _gameMode = true;
      for (final p in _players) {
        p.hearts = 0;
      }
    });
  }

  void _endGame() {
    _closePMMenu();
    setState(() => _gameMode = false);
  }

  void _toggleTableShape() {
    setState(() {
      switch (_tableShape) {
        case _TableShape.rectangle:
          _tableShape = _TableShape.doubleRectangle;
        case _TableShape.doubleRectangle:
          _tableShape = _TableShape.circle;
        case _TableShape.circle:
          _tableShape = _TableShape.rectangle;
      }
    });
  }

  void _togglePMMenu() {
    HapticFeedback.lightImpact();
    setState(() => _pmOpen = !_pmOpen);
    if (_pmOpen) {
      _fabController.forward();
    } else {
      _fabController.reverse();
    }
  }

  void _closePMMenu() {
    if (!_pmOpen) return;
    setState(() => _pmOpen = false);
    _fabController.reverse();
  }

  void _openIdeation() {
    _closePMMenu();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const IdeationScreen()),
    );
  }

  void _openDiscussion() {
    _closePMMenu();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const DiscussionScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final tableSize = min(size.width, size.height) * 0.72;

    return Scaffold(
      backgroundColor: kFelt,
      body: Stack(
        children: [
          // Background texture
          CustomPaint(size: size, painter: FeltTexturePainter()),

          // Table
          Center(
            child: GestureDetector(
              onDoubleTap: _toggleTableShape,
              child: SizedBox(
                width: tableSize,
                height: tableSize,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 350),
                  transitionBuilder: (child, anim) => FadeTransition(
                    opacity: anim,
                    child: ScaleTransition(
                      scale: Tween<double>(begin: 0.92, end: 1.0).animate(
                        CurvedAnimation(
                            parent: anim, curve: Curves.easeOutCubic),
                      ),
                      child: child,
                    ),
                  ),
                  child: switch (_tableShape) {
                    _TableShape.rectangle => _RectangleTable(
                        key: const ValueKey('rect'), size: tableSize),
                    _TableShape.doubleRectangle => _DoubleRectangleTable(
                        key: const ValueKey('double'), size: tableSize),
                    _TableShape.circle => _CircleTable(
                        key: const ValueKey('circle'), size: tableSize),
                  },
                ),
              ),
            ),
          ),

          // Player tokens
          for (int i = 0; i < _players.length; i++)
            PlayerCircleWidget(
              key: ValueKey(_players[i].id),
              player: _players[i],
              number: i + 1,
              screenSize: size,
              onDrag: (delta) => setState(() {
                final p = _players[i];
                p.position = Offset(
                  (p.position.dx + delta.dx).clamp(0.0, size.width - 70),
                  (p.position.dy + delta.dy).clamp(0.0, size.height - 92),
                );
              }),
              onLongPress: () => _showPropertyDialog(_players[i]),
              onDoubleTap: _gameMode ? () => _fillGrass(_players[i]) : null,
              showHearts: _gameMode,
            ),

          // Top counter
          SafeArea(
            child: Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.only(top: 16),
                child: CounterRow(
                  count: _players.length,
                  onMinus: (!_gameMode && _players.length > 4)
                      ? _removePlayer
                      : null,
                  onPlus: (!_gameMode && _players.length < 10)
                      ? _addPlayer
                      : null,
                ),
              ),
            ),
          ),

          // GAME ON badge
          if (_gameMode)
            SafeArea(
              child: Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(top: 20, right: 16),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: kGold.withAlpha(180)),
                      color: kGold.withAlpha(20),
                    ),
                    child: Text(
                      'GAME ON',
                      style: TextStyle(
                        color: kGold.withAlpha(220),
                        fontSize: 11,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ),

          // Bottom: Start Game (non-game mode only)
          if (!_gameMode)
            SafeArea(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 36),
                  child: GoldButton(
                    label: 'Start Game',
                    onPressed: _startGame,
                  ),
                ),
              ),
            ),

          // PM Speed Dial FAB (game mode only)
          if (_gameMode)
            Positioned(
              right: 24,
              bottom: 36,
              child: SafeArea(
                child: _PMSpeedDial(
                  controller: _fabController,
                  isOpen: _pmOpen,
                  onToggle: _togglePMMenu,
                  onIdeation: _openIdeation,
                  onDiscussion: _openDiscussion,
                  onEndGame: _endGame,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  PM SPEED DIAL FAB
// ─────────────────────────────────────────────

class _PMSpeedDial extends StatelessWidget {
  final AnimationController controller;
  final bool isOpen;
  final VoidCallback onToggle;
  final VoidCallback onIdeation;
  final VoidCallback onDiscussion;
  final VoidCallback onEndGame;

  const _PMSpeedDial({
    required this.controller,
    required this.isOpen,
    required this.onToggle,
    required this.onIdeation,
    required this.onDiscussion,
    required this.onEndGame,
  });

  @override
  Widget build(BuildContext context) {
    final endGameAnim = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.0, 0.7, curve: Curves.easeOutCubic),
    );
    final discussionAnim = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.08, 0.78, curve: Curves.easeOutCubic),
    );
    final ideationAnim = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.16, 0.9, curve: Curves.easeOutCubic),
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // Ideation sub-button
        _SubButton(
          animation: ideationAnim,
          emoji: '💡',
          label: 'Ideation',
          onTap: onIdeation,
        ),
        const SizedBox(height: 10),

        // Discussion sub-button
        _SubButton(
          animation: discussionAnim,
          emoji: '⏱',
          label: 'Discussion',
          onTap: onDiscussion,
        ),
        const SizedBox(height: 10),

        // End Game sub-button
        _SubButton(
          animation: endGameAnim,
          emoji: '✕',
          label: 'End Game',
          onTap: onEndGame,
          dimmed: true,
        ),
        const SizedBox(height: 16),

        // Main FAB
        GestureDetector(
          onTap: onToggle,
          child: AnimatedBuilder(
            animation: controller,
            builder: (_, __) => Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: kFelt,
                border: Border.all(
                  color: kGold.withAlpha(
                      (80 + (controller.value * 120).round()).clamp(0, 255)),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: kGold.withAlpha(
                        (30 + (controller.value * 80).round()).clamp(0, 255)),
                    blurRadius: 16,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Center(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: isOpen
                      ? Icon(Icons.close_rounded,
                          key: const ValueKey('close'),
                          color: kGold,
                          size: 22)
                      : Text(
                          '👑',
                          key: const ValueKey('crown'),
                          style: const TextStyle(fontSize: 22),
                        ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SubButton extends StatelessWidget {
  final Animation<double> animation;
  final String emoji;
  final String label;
  final VoidCallback onTap;
  final bool dimmed;

  const _SubButton({
    required this.animation,
    required this.emoji,
    required this.label,
    required this.onTap,
    this.dimmed = false,
  });

  @override
  Widget build(BuildContext context) {
    final labelColor = dimmed
        ? Colors.white.withAlpha(80)
        : Colors.white.withAlpha(200);
    final borderColor = dimmed
        ? Colors.white.withAlpha(20)
        : kGold.withAlpha(60);
    final iconBorderColor = dimmed
        ? Colors.white.withAlpha(25)
        : kGold.withAlpha(80);

    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.4),
          end: Offset.zero,
        ).animate(animation),
        child: GestureDetector(
          onTap: onTap,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Label chip
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: kFeltLight,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: borderColor),
                ),
                child: Text(
                  label,
                  style: TextStyle(
                    color: labelColor,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              // Icon button
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: kFeltLight,
                  border: Border.all(color: iconBorderColor),
                ),
                child: Center(
                  child: Text(emoji,
                      style: TextStyle(
                        fontSize: 20,
                        color: dimmed ? Colors.white.withAlpha(100) : null,
                      )),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  TABLE WIDGETS
// ─────────────────────────────────────────────

class _RectangleTable extends StatelessWidget {
  final double size;
  const _RectangleTable({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: kFeltLight,
        border: Border.all(color: kGold.withAlpha(50), width: 1.5),
        boxShadow: [
          BoxShadow(
              color: kGold.withAlpha(18), blurRadius: 60, spreadRadius: 8),
          BoxShadow(
            color: Colors.black.withAlpha(120),
            blurRadius: 40,
            spreadRadius: -5,
            offset: const Offset(0, 12),
          ),
        ],
      ),
    );
  }
}

class _DoubleRectangleTable extends StatelessWidget {
  final double size;
  const _DoubleRectangleTable({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    const gap = 10.0;
    final rectH = (size - gap) / 2;
    final decoration = BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      color: kFeltLight,
      border: Border.all(color: kGold.withAlpha(50), width: 1.5),
      boxShadow: [
        BoxShadow(color: kGold.withAlpha(18), blurRadius: 40, spreadRadius: 4),
        BoxShadow(
          color: Colors.black.withAlpha(100),
          blurRadius: 30,
          spreadRadius: -4,
          offset: const Offset(0, 8),
        ),
      ],
    );

    return SizedBox(
      width: size,
      height: size,
      child: Column(
        children: [
          Container(width: size, height: rectH, decoration: decoration),
          const SizedBox(height: gap),
          Container(width: size, height: rectH, decoration: decoration),
        ],
      ),
    );
  }
}

class _CircleTable extends StatelessWidget {
  final double size;
  const _CircleTable({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: kFeltLight,
        border: Border.all(color: kGold.withAlpha(50), width: 1.5),
        boxShadow: [
          BoxShadow(color: kGold.withAlpha(18), blurRadius: 60, spreadRadius: 8),
          BoxShadow(
            color: Colors.black.withAlpha(120),
            blurRadius: 40,
            spreadRadius: -5,
            offset: const Offset(0, 12),
          ),
        ],
      ),
    );
  }
}
