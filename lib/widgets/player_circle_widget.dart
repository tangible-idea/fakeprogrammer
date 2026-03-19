import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/colors.dart';
import '../models/player.dart';

class PlayerCircleWidget extends StatefulWidget {
  final Player player;
  final int number;
  final Size screenSize;
  final Function(Offset) onDrag;
  final VoidCallback onLongPress;
  final VoidCallback? onDoubleTap;
  final bool showHearts;

  const PlayerCircleWidget({
    super.key,
    required this.player,
    required this.number,
    required this.screenSize,
    required this.onDrag,
    required this.onLongPress,
    this.onDoubleTap,
    this.showHearts = false,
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
      duration: const Duration(milliseconds: 500),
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
          onDoubleTap: widget.onDoubleTap == null
              ? null
              : () {
                  HapticFeedback.lightImpact();
                  widget.onDoubleTap!();
                },
          child: AnimatedScale(
            scale: _isDragging ? 1.12 : 1.0,
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOutCubic,
            child: _TokenCircle(
              player: widget.player,
              number: widget.number,
              isDragging: _isDragging,
              showHearts: widget.showHearts,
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
  final bool showHearts;

  const _TokenCircle({
    required this.player,
    required this.number,
    required this.isDragging,
    required this.showHearts,
  });

  @override
  Widget build(BuildContext context) {
    final color = player.color;
    final darkened = Color.lerp(color, Colors.black, 0.18)!;
    final isWinner = player.hearts >= 5;

    return SizedBox(
      width: 70,
      height: showHearts ? 88 : 70,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Token circle
          Stack(
            clipBehavior: Clip.none,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: color,
                  border: Border.all(
                    color: isWinner
                        ? kGold.withAlpha(220)
                        : isDragging
                            ? Colors.white.withAlpha(90)
                            : Colors.white.withAlpha(28),
                    width: isWinner ? 2.5 : 2,
                  ),
                  boxShadow: [
                    if (isWinner)
                      BoxShadow(
                        color: kGold.withAlpha(140),
                        blurRadius: 20,
                        spreadRadius: 3,
                      ),
                    BoxShadow(
                      color: color.withAlpha(isDragging ? 160 : 90),
                      blurRadius: isDragging ? 22 : 12,
                      spreadRadius: isDragging ? 2 : 0,
                      offset: const Offset(0, 4),
                    ),
                    BoxShadow(
                      color: darkened.withAlpha(200),
                      blurRadius: 0,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    '$number',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -1,
                      height: 1,
                    ),
                  ),
                ),
              ),

              // PM badge
              if (player.isPM)
                Positioned(
                  top: -4,
                  right: -4,
                  child: _PMBadge(),
                ),
            ],
          ),

          if (showHearts) ...[
            const SizedBox(height: 6),
            _GrassGrid(filled: player.hearts),
          ],
        ],
      ),
    );
  }
}

class _GrassGrid extends StatelessWidget {
  final int filled; // 0–5

  const _GrassGrid({required this.filled});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        final isFilled = i < filled;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 1.5),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: isFilled ? kGold : const Color(0xFF151A22),
              boxShadow: isFilled
                  ? [BoxShadow(color: kGold.withAlpha(120), blurRadius: 6)]
                  : null,
            ),
          ),
        );
      }),
    );
  }
}

class _PMBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: kGold,
        border: Border.all(color: kFelt, width: 2.5),
        boxShadow: [
          BoxShadow(
            color: kGold.withAlpha(140),
            blurRadius: 8,
          ),
        ],
      ),
      child: const Center(
        child: Text(
          '♛',
          style: TextStyle(
            fontSize: 11,
            color: Color(0xFF071407),
            height: 1,
          ),
        ),
      ),
    );
  }
}
