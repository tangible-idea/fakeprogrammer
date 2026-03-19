import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/player.dart';

class PlayerCircleWidget extends StatefulWidget {
  final Player player;
  final int number;
  final Size screenSize;
  final Function(Offset) onDrag;
  final VoidCallback onLongPress;

  const PlayerCircleWidget({
    super.key,
    required this.player,
    required this.number,
    required this.screenSize,
    required this.onDrag,
    required this.onLongPress,
  });

  @override
  State<PlayerCircleWidget> createState() => _PlayerCircleWidgetState();
}

class _PlayerCircleWidgetState extends State<PlayerCircleWidget>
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
