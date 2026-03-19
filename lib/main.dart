import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarBrightness: Brightness.dark,
    ),
  );
  runApp(const FakeProgrammerApp());
}

// ─────────────────────────────────────────────
//  CONSTANTS
// ─────────────────────────────────────────────

const Color kFelt = Color(0xFF0D1F0D);
const Color kFeltLight = Color(0xFF152815);
const Color kGold = Color(0xFFC9A84C);

const List<Color> kPlayerColors = [
  Color(0xFFE74C3C),
  Color(0xFF3498DB),
  Color(0xFF2ECC71),
  Color(0xFFF39C12),
  Color(0xFF9B59B6),
  Color(0xFF1ABC9C),
  Color(0xFFE91E63),
  Color(0xFFFF7043),
  Color(0xFF00BCD4),
  Color(0xFF8BC34A),
];

const List<Map<String, String>> kTopics = [
  // Language
  {'big': 'Language', 'small': 'Palindrome'},
  {'big': 'Language', 'small': 'Onomatopoeia'},
  {'big': 'Language', 'small': 'Oxymoron'},
  {'big': 'Language', 'small': 'Euphemism'},
  {'big': 'Language', 'small': 'Spoonerism'},
  {'big': 'Language', 'small': 'Portmanteau'},
  // Tech
  {'big': 'Tech', 'small': 'Quantum Computing'},
  {'big': 'Tech', 'small': 'Neural Network'},
  {'big': 'Tech', 'small': 'Blockchain'},
  {'big': 'Tech', 'small': 'Deepfake'},
  {'big': 'Tech', 'small': 'Dark Pattern'},
  {'big': 'Tech', 'small': 'Zero-day'},
  // Science
  {'big': 'Science', 'small': 'Black Hole'},
  {'big': 'Science', 'small': 'Dark Matter'},
  {'big': 'Science', 'small': 'CRISPR'},
  {'big': 'Science', 'small': 'Fermentation'},
  {'big': 'Science', 'small': 'Bioluminescence'},
  {'big': 'Science', 'small': 'String Theory'},
  {'big': 'Science', 'small': 'Entropy'},
  // Philosophy
  {'big': 'Philosophy', 'small': 'Nihilism'},
  {'big': 'Philosophy', 'small': 'Existentialism'},
  {'big': 'Philosophy', 'small': 'Solipsism'},
  {'big': 'Philosophy', 'small': 'Determinism'},
  {'big': 'Philosophy', 'small': 'Absurdism'},
  {'big': 'Philosophy', 'small': 'Stoicism'},
  // Art
  {'big': 'Art', 'small': 'Dadaism'},
  {'big': 'Art', 'small': "Trompe-l'oeil"},
  {'big': 'Art', 'small': 'Chiaroscuro'},
  {'big': 'Art', 'small': 'Kitsch'},
  {'big': 'Art', 'small': 'Surrealism'},
  {'big': 'Art', 'small': 'Iconoclasm'},
  // Music
  {'big': 'Music', 'small': 'Counterpoint'},
  {'big': 'Music', 'small': 'Polyrhythm'},
  {'big': 'Music', 'small': 'Leitmotif'},
  {'big': 'Music', 'small': 'Dissonance'},
  {'big': 'Music', 'small': 'Syncopation'},
  {'big': 'Music', 'small': 'Retrograde'},
  // Nature
  {'big': 'Nature', 'small': 'Symbiosis'},
  {'big': 'Nature', 'small': 'Mycelium'},
  {'big': 'Nature', 'small': 'Murmuration'},
  {'big': 'Nature', 'small': 'Metamorphosis'},
  {'big': 'Nature', 'small': 'Camouflage'},
  // Society
  {'big': 'Society', 'small': 'Gentrification'},
  {'big': 'Society', 'small': 'Herd Mentality'},
  {'big': 'Society', 'small': 'Social Contract'},
  {'big': 'Society', 'small': 'Gaslighting'},
  {'big': 'Society', 'small': 'Impostor Syndrome'},
  {'big': 'Society', 'small': 'Cancel Culture'},
  // History
  {'big': 'History', 'small': 'Renaissance'},
  {'big': 'History', 'small': 'Silk Road'},
  {'big': 'History', 'small': 'Cold War'},
  {'big': 'History', 'small': 'Printing Press'},
  {'big': 'History', 'small': 'Crusades'},
  {'big': 'History', 'small': 'Black Death'},
  // Math
  {'big': 'Math', 'small': 'Möbius Strip'},
  {'big': 'Math', 'small': 'Chaos Theory'},
  {'big': 'Math', 'small': 'Fibonacci Spiral'},
  {'big': 'Math', 'small': 'Infinity'},
  {'big': 'Math', 'small': 'Paradox'},
  {'big': 'Math', 'small': "Zeno's Paradox"},
  // Cinema
  {'big': 'Cinema', 'small': 'MacGuffin'},
  {'big': 'Cinema', 'small': 'Unreliable Narrator'},
  {'big': 'Cinema', 'small': 'Jump Cut'},
  {'big': 'Cinema', 'small': 'Found Footage'},
  {'big': 'Cinema', 'small': 'Cliffhanger'},
  {'big': 'Cinema', 'small': 'Red Herring'},
  // Psychology
  {'big': 'Psychology', 'small': 'Cognitive Dissonance'},
  {'big': 'Psychology', 'small': 'Uncanny Valley'},
  {'big': 'Psychology', 'small': 'Placebo Effect'},
  {'big': 'Psychology', 'small': 'Dunning-Kruger'},
  {'big': 'Psychology', 'small': 'Anchoring Bias'},
  {'big': 'Psychology', 'small': 'Confirmation Bias'},
  // Economy
  {'big': 'Economy', 'small': 'Pyramid Scheme'},
  {'big': 'Economy', 'small': 'Tragedy of Commons'},
  {'big': 'Economy', 'small': 'Dead Cat Bounce'},
  {'big': 'Economy', 'small': 'Dark Pool'},
  {'big': 'Economy', 'small': 'Invisible Hand'},
  // Game
  {'big': 'Game', 'small': "Prisoner's Dilemma"},
  {'big': 'Game', 'small': 'Easter Egg'},
  {'big': 'Game', 'small': 'Speedrun'},
  {'big': 'Game', 'small': 'Sandbox Mode'},
  {'big': 'Game', 'small': 'Permadeath'},
  // Internet
  {'big': 'Internet', 'small': 'Meme'},
  {'big': 'Internet', 'small': 'Dark Web'},
  {'big': 'Internet', 'small': 'Doomscrolling'},
  {'big': 'Internet', 'small': 'Catfish'},
  {'big': 'Internet', 'small': 'Deepstate Wiki'},
  // Food
  {'big': 'Food', 'small': 'Umami'},
  {'big': 'Food', 'small': 'Molecular Gastronomy'},
  {'big': 'Food', 'small': 'Fermentation'},
  {'big': 'Food', 'small': 'Maillard Reaction'},
  // Space
  {'big': 'Space', 'small': 'Dyson Sphere'},
  {'big': 'Space', 'small': 'Wormhole'},
  {'big': 'Space', 'small': 'Singularity'},
  {'big': 'Space', 'small': 'Red Dwarf'},
  {'big': 'Space', 'small': 'Cosmic Inflation'},
  // Weird & Fun
  {'big': 'Weird', 'small': 'Spontaneous Combustion'},
  {'big': 'Weird', 'small': 'Mandela Effect'},
  {'big': 'Weird', 'small': 'Déjà Vu'},
  {'big': 'Weird', 'small': 'Schrödinger\'s Cat'},
  {'big': 'Weird', 'small': 'Fermi Paradox'},
];

// ─────────────────────────────────────────────
//  DATA MODEL
// ─────────────────────────────────────────────

class Player {
  final int id;
  Offset position;
  Color color;
  bool isPM;

  Player({
    required this.id,
    required this.position,
    required this.color,
    this.isPM = false,
  });
}

// ─────────────────────────────────────────────
//  APP
// ─────────────────────────────────────────────

class FakeProgrammerApp extends StatelessWidget {
  const FakeProgrammerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FakeProgrammer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: kFelt,
        colorScheme: const ColorScheme.dark(primary: kGold),
      ),
      home: const GameSetupScreen(),
    );
  }
}

// ─────────────────────────────────────────────
//  SETUP SCREEN
// ─────────────────────────────────────────────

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
      builder: (_) => _PropertyDialog(
        player: player,
        players: _players,
        onChanged: () => setState(() {}),
      ),
    );
  }

  void _startGame() => setState(() => _gameMode = true);
  void _endGame() => setState(() => _gameMode = false);

  void _openPMMenu() {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        pageBuilder: (ctx, a1, a2) => const _PMTopicScreen(),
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
          // Felt texture
          CustomPaint(
            size: size,
            painter: _FeltTexturePainter(),
          ),

          // Table circle
          Center(
            child: Container(
              width: tableSize,
              height: tableSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: kFeltLight,
                border: Border.all(
                  color: kGold.withAlpha(76),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: kGold.withAlpha(13),
                    blurRadius: 60,
                    spreadRadius: 10,
                  ),
                  BoxShadow(
                    color: Colors.black.withAlpha(76),
                    blurRadius: 40,
                    spreadRadius: -5,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
            ),
          ),

          // Player circles
          for (int i = 0; i < _players.length; i++)
            _PlayerCircleWidget(
              key: ValueKey(_players[i].id),
              player: _players[i],
              number: i + 1,
              screenSize: size,
              onDrag: (delta) => setState(() {
                final p = _players[i];
                p.position = Offset(
                  (p.position.dx + delta.dx).clamp(0.0, size.width - 70),
                  (p.position.dy + delta.dy).clamp(0.0, size.height - 70),
                );
              }),
              onLongPress: () => _showPropertyDialog(_players[i]),
            ),

          // Top counter
          SafeArea(
            child: Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.only(top: 16),
                child: _CounterRow(
                  count: _players.length,
                  onMinus: (!_gameMode && _players.length > 4) ? _removePlayer : null,
                  onPlus: (!_gameMode && _players.length < 10) ? _addPlayer : null,
                ),
              ),
            ),
          ),

          // Game badge
          if (_gameMode)
            SafeArea(
              child: Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(top: 20, right: 16),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: kGold),
                      color: kGold.withAlpha(38),
                    ),
                    child: const Text(
                      '🎮 GAME ON',
                      style: TextStyle(
                          color: kGold,
                          fontSize: 11,
                          letterSpacing: 1,
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ),
            ),

          // Bottom actions
          SafeArea(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 36),
                child: _gameMode
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _GoldButton(
                            label: '👑   Project Manager 메뉴',
                            onPressed: _openPMMenu,
                          ),
                          const SizedBox(height: 14),
                          TextButton(
                            onPressed: _endGame,
                            child: Text(
                              '게임 종료',
                              style: TextStyle(
                                color: Colors.white.withAlpha(102),
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      )
                    : _GoldButton(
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

// ─────────────────────────────────────────────
//  FELT TEXTURE PAINTER
// ─────────────────────────────────────────────

class _FeltTexturePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withAlpha(5)
      ..strokeWidth = 0.6;
    const spacing = 5.0;
    final diag = size.width + size.height;
    for (double d = 0; d < diag; d += spacing) {
      canvas.drawLine(Offset(d, 0), Offset(0, d), paint);
    }
    for (double d = 0; d < diag; d += spacing) {
      canvas.drawLine(Offset(size.width - d, 0), Offset(size.width, d), paint);
    }
  }

  @override
  bool shouldRepaint(_FeltTexturePainter old) => false;
}

// ─────────────────────────────────────────────
//  PLAYER CIRCLE WIDGET
// ─────────────────────────────────────────────

class _PlayerCircleWidget extends StatefulWidget {
  final Player player;
  final int number;
  final Size screenSize;
  final Function(Offset) onDrag;
  final VoidCallback onLongPress;

  const _PlayerCircleWidget({
    super.key,
    required this.player,
    required this.number,
    required this.screenSize,
    required this.onDrag,
    required this.onLongPress,
  });

  @override
  State<_PlayerCircleWidget> createState() => _PlayerCircleWidgetState();
}

class _PlayerCircleWidgetState extends State<_PlayerCircleWidget>
    with SingleTickerProviderStateMixin {
  bool _isDragging = false;
  late AnimationController _popController;
  late Animation<double> _popAnim;

  @override
  void initState() {
    super.initState();
    _popController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _popAnim = CurvedAnimation(parent: _popController, curve: Curves.elasticOut);
    _popController.forward();
  }

  @override
  void dispose() {
    _popController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: widget.player.position.dx,
      top: widget.player.position.dy,
      child: ScaleTransition(
        scale: _popAnim,
        child: GestureDetector(
          onPanStart: (_) => setState(() => _isDragging = true),
          onPanUpdate: (d) => widget.onDrag(d.delta),
          onPanEnd: (_) => setState(() => _isDragging = false),
          onLongPress: () {
            HapticFeedback.mediumImpact();
            widget.onLongPress();
          },
          child: AnimatedScale(
            scale: _isDragging ? 1.15 : 1.0,
            duration: const Duration(milliseconds: 150),
            child: _TokenCircle(
              player: widget.player,
              number: widget.number,
              isDragging: _isDragging,
            ),
          ),
        ),
      ),
    );
  }
}

class _TokenCircle extends StatelessWidget {
  final Player player;
  final int number;
  final bool isDragging;

  const _TokenCircle({
    required this.player,
    required this.number,
    required this.isDragging,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 70,
      height: 88,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Crown
          if (player.isPM)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 300),
                builder: (_, v, child) => Transform.translate(
                  offset: Offset(0, -4 * sin(v * pi)),
                  child: child,
                ),
                child: const Center(
                  child: Text('👑', style: TextStyle(fontSize: 20)),
                ),
              ),
            ),

          // Token body
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                center: const Alignment(-0.3, -0.4),
                radius: 0.85,
                colors: [
                  Color.lerp(player.color, Colors.white, 0.38)!,
                  player.color,
                  Color.lerp(player.color, Colors.black, 0.22)!,
                ],
                stops: const [0.0, 0.55, 1.0],
              ),
              boxShadow: [
                BoxShadow(
                  color: player.color.withAlpha(isDragging ? 153 : 102),
                  blurRadius: isDragging ? 28 : 14,
                  spreadRadius: isDragging ? 4 : 0,
                  offset: const Offset(0, 4),
                ),
                const BoxShadow(
                  color: Colors.black45,
                  blurRadius: 8,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            // Specular highlight
            foregroundDecoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                center: const Alignment(-0.4, -0.6),
                radius: 0.5,
                colors: [
                  Colors.white.withAlpha(64),
                  Colors.transparent,
                ],
              ),
            ),
            child: Center(
              child: Text(
                '$number',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  shadows: [
                    Shadow(
                      color: Colors.black45,
                      blurRadius: 4,
                      offset: Offset(0, 1),
                    ),
                  ],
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
//  COUNTER ROW
// ─────────────────────────────────────────────

class _CounterRow extends StatelessWidget {
  final int count;
  final VoidCallback? onMinus;
  final VoidCallback? onPlus;

  const _CounterRow({
    required this.count,
    this.onMinus,
    this.onPlus,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: kGold.withAlpha(102)),
        color: Colors.black.withAlpha(102),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _CtrlBtn(label: '−', onTap: onMinus),
          const SizedBox(width: 18),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            transitionBuilder: (child, anim) => ScaleTransition(
              scale: anim,
              child: child,
            ),
            child: Text(
              '$count',
              key: ValueKey(count),
              style: const TextStyle(
                color: kGold,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 18),
          _CtrlBtn(label: '+', onTap: onPlus),
        ],
      ),
    );
  }
}

class _CtrlBtn extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;

  const _CtrlBtn({required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    final active = onTap != null;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: active ? kGold : kGold.withAlpha(64),
          ),
          color: Colors.transparent,
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: active ? kGold : kGold.withAlpha(64),
              fontSize: 22,
              height: 1,
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  GOLD BUTTON
// ─────────────────────────────────────────────

class _GoldButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const _GoldButton({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: kGold,
        foregroundColor: const Color(0xFF1A1A0A),
        padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50),
        ),
        elevation: 10,
        shadowColor: kGold.withAlpha(102),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.3,
        ),
      ),
      child: Text(label),
    );
  }
}

// ─────────────────────────────────────────────
//  PROPERTY DIALOG
// ─────────────────────────────────────────────

class _PropertyDialog extends StatefulWidget {
  final Player player;
  final List<Player> players;
  final VoidCallback onChanged;

  const _PropertyDialog({
    required this.player,
    required this.players,
    required this.onChanged,
  });

  @override
  State<_PropertyDialog> createState() => _PropertyDialogState();
}

class _PropertyDialogState extends State<_PropertyDialog> {
  late Color _selected;
  late bool _isPM;

  @override
  void initState() {
    super.initState();
    _selected = widget.player.color;
    _isPM = widget.player.isPM;
  }

  void _togglePM(bool v) {
    setState(() => _isPM = v);
    if (v) {
      for (final p in widget.players) {
        p.isPM = false;
      }
      widget.player.isPM = true;
    } else {
      widget.player.isPM = false;
    }
    widget.onChanged();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 40),
      child: Container(
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: const Color(0xFF0D1F0D),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: kGold.withAlpha(128)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(204),
              blurRadius: 50,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              '플레이어 설정',
              style: TextStyle(
                color: kGold,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 22),

            // Color palette
            Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: kPlayerColors.map((color) {
                final isSelected = color == _selected;
                return GestureDetector(
                  onTap: () {
                    setState(() => _selected = color);
                    widget.player.color = color;
                    widget.onChanged();
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: color,
                      border: Border.all(
                        color: isSelected ? Colors.white : Colors.transparent,
                        width: 3,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: color.withAlpha(153),
                                blurRadius: 12,
                                spreadRadius: 2,
                              )
                            ]
                          : null,
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 22),

            // PM toggle
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: Colors.white.withAlpha(13),
                border: Border.all(color: Colors.white.withAlpha(25)),
              ),
              child: Row(
                children: [
                  const Text('👑', style: TextStyle(fontSize: 22)),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Project Manager',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          '1명만 선택 가능',
                          style: TextStyle(
                            color: Colors.white38,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: _isPM,
                    onChanged: _togglePM,
                    activeThumbColor: kGold,
                    activeTrackColor: kGold.withAlpha(102),
                    inactiveThumbColor: Colors.white38,
                    inactiveTrackColor: Colors.white12,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            // Close
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  foregroundColor: kGold,
                  side: BorderSide(color: kGold.withAlpha(102)),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('완료'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  PM TOPIC SCREEN
// ─────────────────────────────────────────────

class _PMTopicScreen extends StatefulWidget {
  const _PMTopicScreen();

  @override
  State<_PMTopicScreen> createState() => _PMTopicScreenState();
}

class _PMTopicScreenState extends State<_PMTopicScreen>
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
      backgroundColor: const Color(0xFF080D08),
      body: FadeTransition(
        opacity: _fadeController,
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 24),

              // Title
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

              // Counter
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

              // Card PageView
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
                        child: _TopicCard(topic: _deck[i]),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              // Swipe hint
              Text(
                '← 스와이프하거나 버튼으로 넘기기 →',
                style: TextStyle(
                  color: Colors.white.withAlpha(51),
                  fontSize: 12,
                  letterSpacing: 0.5,
                ),
              ),

              const SizedBox(height: 20),

              // Nav arrows
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _ArrowButton(
                    icon: Icons.chevron_left_rounded,
                    onTap: _idx > 0 ? _prev : null,
                  ),
                  const SizedBox(width: 40),
                  _ArrowButton(
                    icon: Icons.chevron_right_rounded,
                    onTap: _idx < _deck.length - 1 ? _next : null,
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Shuffle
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

              // Close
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

// ─────────────────────────────────────────────
//  TOPIC CARD
// ─────────────────────────────────────────────

class _TopicCard extends StatelessWidget {
  final Map<String, String> topic;

  const _TopicCard({required this.topic});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1C3A1C), Color(0xFF0D1F0D), Color(0xFF080D08)],
          stops: [0.0, 0.5, 1.0],
        ),
        border: Border.all(color: kGold.withAlpha(153), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: kGold.withAlpha(38),
            blurRadius: 40,
            spreadRadius: 4,
          ),
          BoxShadow(
            color: Colors.black.withAlpha(179),
            blurRadius: 30,
          ),
        ],
      ),
      child: Stack(
        children: [
          // Corner decoration
          Positioned(
            top: 16,
            left: 20,
            child: Text('◈', style: TextStyle(color: kGold.withAlpha(64), fontSize: 14)),
          ),
          Positioned(
            top: 16,
            right: 20,
            child: Text('◈', style: TextStyle(color: kGold.withAlpha(64), fontSize: 14)),
          ),
          Positioned(
            bottom: 16,
            left: 20,
            child: Text('◈', style: TextStyle(color: kGold.withAlpha(64), fontSize: 14)),
          ),
          Positioned(
            bottom: 16,
            right: 20,
            child: Text('◈', style: TextStyle(color: kGold.withAlpha(64), fontSize: 14)),
          ),

          // Card content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'BIG TOPIC',
                  style: TextStyle(
                    color: kGold.withAlpha(128),
                    fontSize: 10,
                    letterSpacing: 4,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  topic['big']!,
                  style: TextStyle(
                    color: Colors.white.withAlpha(128),
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.5,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 20, horizontal: 60),
                  child: Row(
                    children: [
                      Expanded(
                        child: Divider(
                            color: kGold.withAlpha(76), thickness: 1),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text('✦',
                            style: TextStyle(
                                color: kGold.withAlpha(128), fontSize: 12)),
                      ),
                      Expanded(
                        child: Divider(
                            color: kGold.withAlpha(76), thickness: 1),
                      ),
                    ],
                  ),
                ),
                Text(
                  'SMALL TOPIC',
                  style: TextStyle(
                    color: kGold.withAlpha(128),
                    fontSize: 10,
                    letterSpacing: 4,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  topic['small']!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.3,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  ARROW BUTTON
// ─────────────────────────────────────────────

class _ArrowButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const _ArrowButton({required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    final active = onTap != null;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: active ? kGold.withAlpha(128) : Colors.white12,
          ),
          color: active ? kGold.withAlpha(26) : Colors.transparent,
        ),
        child: Icon(
          icon,
          color: active ? kGold : Colors.white24,
          size: 32,
        ),
      ),
    );
  }
}
