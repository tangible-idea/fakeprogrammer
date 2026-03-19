import 'dart:math';
import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../models/player.dart';
import '../widgets/felt_texture_painter.dart';
import '../widgets/player_circle_widget.dart';
import '../widgets/counter_row.dart';
import '../widgets/gold_button.dart';
import '../widgets/property_dialog.dart';
import 'pm_topic_screen.dart';

enum _TableShape { rectangle, triangle }

class GameSetupScreen extends StatefulWidget {
  const GameSetupScreen({super.key});

  @override
  State<GameSetupScreen> createState() => _GameSetupScreenState();
}

class _GameSetupScreenState extends State<GameSetupScreen> {
  final List<Player> _players = [];
  int _idCounter = 0;
  bool _gameMode = false;
  bool _initialized = false;
  _TableShape _tableShape = _TableShape.rectangle;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _initialized = true;
      _initPlayers(5);
    }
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

  void _endGame() => setState(() => _gameMode = false);

  void _toggleTableShape() {
    setState(() {
      _tableShape = _tableShape == _TableShape.rectangle
          ? _TableShape.triangle
          : _TableShape.rectangle;
    });
  }

  void _openPMMenu() {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        pageBuilder: (ctx, a1, a2) => const PMTopicScreen(),
        transitionsBuilder: (ctx, anim, a2, child) =>
            FadeTransition(opacity: anim, child: child),
      ),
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
          CustomPaint(
            size: size,
            painter: FeltTexturePainter(),
          ),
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
                        CurvedAnimation(parent: anim, curve: Curves.easeOutCubic),
                      ),
                      child: child,
                    ),
                  ),
                  child: _tableShape == _TableShape.rectangle
                      ? _RectangleTable(key: const ValueKey('rect'), size: tableSize)
                      : _TriangleTable(key: const ValueKey('tri'), size: tableSize),
                ),
              ),
            ),
          ),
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
          SafeArea(
            child: Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.only(top: 16),
                child: CounterRow(
                  count: _players.length,
                  onMinus: (!_gameMode && _players.length > 4) ? _removePlayer : null,
                  onPlus: (!_gameMode && _players.length < 10) ? _addPlayer : null,
                ),
              ),
            ),
          ),
          if (_gameMode)
            SafeArea(
              child: Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(top: 20, right: 16),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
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
          SafeArea(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 36),
                child: _gameMode
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          GoldButton(
                            label: '👑   Project Manager',
                            onPressed: _openPMMenu,
                          ),
                          const SizedBox(height: 14),
                          TextButton(
                            onPressed: _endGame,
                            child: Text(
                              'End Game',
                              style: TextStyle(
                                color: Colors.white.withAlpha(80),
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      )
                    : GoldButton(
                        label: 'Start Game',
                        onPressed: _startGame,
                      ),
              ),
            ),
          ),
        ],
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

class _TriangleTable extends StatelessWidget {
  final double size;
  const _TriangleTable({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _TrianglePainter()),
    );
  }
}

class _TrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    // Equilateral triangle centered in bounding box
    final triH = w * sqrt(3) / 2;
    final topY = (h - triH) / 2;
    final botY = topY + triH;

    final path = Path()
      ..moveTo(w / 2, topY)
      ..lineTo(w, botY)
      ..lineTo(0, botY)
      ..close();

    // Glow
    canvas.drawPath(
      path,
      Paint()
        ..color = kGold.withAlpha(18)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 32),
    );
    // Bottom shadow
    canvas.drawPath(
      path,
      Paint()
        ..color = Colors.black.withAlpha(120)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 20),
    );
    // Fill
    canvas.drawPath(path, Paint()..color = kFeltLight);
    // Border
    canvas.drawPath(
      path,
      Paint()
        ..color = kGold.withAlpha(50)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_TrianglePainter old) => false;
}
