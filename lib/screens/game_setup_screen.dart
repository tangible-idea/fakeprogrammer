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

  void _decrementHearts(Player player) {
    if (player.hearts <= 0) return;
    setState(() => player.hearts--);
  }

  void _startGame() {
    setState(() {
      _gameMode = true;
      for (final p in _players) {
        p.hearts = 5;
      }
    });
  }

  void _endGame() => setState(() => _gameMode = false);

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
            child: Container(
              width: tableSize,
              height: tableSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: kFeltLight,
                border: Border.all(
                  color: kGold.withAlpha(50),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: kGold.withAlpha(18),
                    blurRadius: 60,
                    spreadRadius: 10,
                  ),
                  BoxShadow(
                    color: Colors.black.withAlpha(120),
                    blurRadius: 40,
                    spreadRadius: -5,
                    offset: const Offset(0, 12),
                  ),
                ],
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
              onDoubleTap: _gameMode ? () => _decrementHearts(_players[i]) : null,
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
                            label: '👑   Project Manager 메뉴',
                            onPressed: _openPMMenu,
                          ),
                          const SizedBox(height: 14),
                          TextButton(
                            onPressed: _endGame,
                            child: Text(
                              '게임 종료',
                              style: TextStyle(
                                color: Colors.white.withAlpha(80),
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      )
                    : GoldButton(
                        label: '게임 시작',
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
