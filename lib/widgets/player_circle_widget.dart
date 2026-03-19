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
    final isEliminated = player.hearts <= 0;

    return SizedBox(
      width: 70,
      height: 92,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Token circle
          Stack(
            clipBehavior: Clip.none,
            children: [
              AnimatedOpacity(
                opacity: isEliminated ? 0.35 : 1.0,
                duration: const Duration(milliseconds: 300),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color,
                    border: Border.all(
                      color: isDragging
                          ? Colors.white.withAlpha(90)
                          : Colors.white.withAlpha(28),
                      width: 2,
                    ),
                    boxShadow: isEliminated
                        ? []
                        : [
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
                      style: TextStyle(
                        color: Colors.white.withAlpha(isEliminated ? 80 : 255),
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -1,
                        height: 1,
                      ),
                    ),
                  ),
                ),
              ),

              // Eliminated X overlay
              if (isEliminated)
                Positioned.fill(
                  child: Container(
                    decoration: const BoxDecoration(shape: BoxShape.circle),
                    child: const Center(
                      child: Icon(Icons.close_rounded,
                          color: Colors.white54, size: 28),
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
            _HeartsRow(total: 5, remaining: player.hearts),
          ],
        ],
      ),
    );
  }
}

class _HeartsRow extends StatelessWidget {
  final int total;
  final int remaining;

  const _HeartsRow({required this.total, required this.remaining});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: List.generate(total, (i) {
        final filled = i < remaining;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 1.5),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            child: Icon(
              filled ? Icons.favorite_rounded : Icons.favorite_outline_rounded,
              size: 10,
              color: filled ? kGold : Colors.white.withAlpha(35),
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
