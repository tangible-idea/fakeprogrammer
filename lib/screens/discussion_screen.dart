import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/colors.dart';

class DiscussionScreen extends StatefulWidget {
  const DiscussionScreen({super.key});

  @override
  State<DiscussionScreen> createState() => _DiscussionScreenState();
}

class _DiscussionScreenState extends State<DiscussionScreen> {
  static const List<int> _presets = [30, 60, 90, 120];

  int? _selectedDuration;
  int _remaining = 0;
  bool _isRunning = false;
  bool _isFinished = false;
  Timer? _timer;

  void _selectDuration(int seconds) {
    _timer?.cancel();
    HapticFeedback.selectionClick();
    setState(() {
      _selectedDuration = seconds;
      _remaining = seconds;
      _isRunning = false;
      _isFinished = false;
    });
  }

  void _toggle() {
    if (_isFinished) return;
    if (_isRunning) {
      _timer?.cancel();
      setState(() => _isRunning = false);
    } else {
      setState(() => _isRunning = true);
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (_remaining <= 1) {
          _timer?.cancel();
          setState(() {
            _remaining = 0;
            _isRunning = false;
            _isFinished = true;
          });
          HapticFeedback.heavyImpact();
        } else {
          setState(() => _remaining--);
          if (_remaining <= 5) HapticFeedback.lightImpact();
        }
      });
    }
  }

  void _reset() {
    _timer?.cancel();
    HapticFeedback.selectionClick();
    setState(() {
      _remaining = _selectedDuration ?? 0;
      _isRunning = false;
      _isFinished = false;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatTime(int seconds) {
    if (seconds >= 60) {
      final m = seconds ~/ 60;
      final s = seconds % 60;
      return '$m:${s.toString().padLeft(2, '0')}';
    }
    return '$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final total = (_selectedDuration ?? 1).toDouble();
    final progress = _selectedDuration == null ? 0.0 : _remaining / total;
    final isLow = _remaining <= 5 && _selectedDuration != null && !_isFinished;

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
                  IconButton(
                    icon: Icon(Icons.arrow_back_ios_rounded,
                        color: kGold, size: 18),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Expanded(
                    child: Text(
                      'DISCUSSION',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: kGold,
                        fontSize: 13,
                        letterSpacing: 4,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),

            const SizedBox(height: 36),

            // Duration presets
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: _presets.map((s) {
                final isSelected = _selectedDuration == s;
                final label = s >= 60 ? '${s ~/ 60}m' : '${s}s';
                return GestureDetector(
                  onTap: () => _selectDuration(s),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 7),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: isSelected ? kGold.withAlpha(18) : Colors.transparent,
                      border: Border.all(
                        color: isSelected
                            ? kGold.withAlpha(200)
                            : Colors.white.withAlpha(35),
                        width: isSelected ? 1.5 : 1,
                      ),
                    ),
                    child: Text(
                      label,
                      style: TextStyle(
                        color: isSelected ? kGold : Colors.white.withAlpha(80),
                        fontSize: 15,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w400,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const Spacer(),

            // Timer circle
            if (_selectedDuration != null) ...[
              SizedBox(
                width: 230,
                height: 230,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Background track
                    SizedBox.expand(
                      child: CircularProgressIndicator(
                        value: 1.0,
                        strokeWidth: 5,
                        color: Colors.white.withAlpha(12),
                      ),
                    ),
                    // Progress arc
                    SizedBox.expand(
                      child: CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 5,
                        strokeCap: StrokeCap.round,
                        color: _isFinished
                            ? Colors.white.withAlpha(60)
                            : isLow
                                ? const Color(0xFFFF4444)
                                : kGold,
                      ),
                    ),
                    // Center content
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 180),
                          child: _isFinished
                              ? Text(
                                  "Time's Up!",
                                  key: const ValueKey('fin'),
                                  style: TextStyle(
                                    color: Colors.white.withAlpha(120),
                                    fontSize: 22,
                                    fontWeight: FontWeight.w300,
                                    letterSpacing: 0.5,
                                  ),
                                )
                              : Text(
                                  _formatTime(_remaining),
                                  key: ValueKey(_remaining),
                                  style: TextStyle(
                                    color: isLow
                                        ? const Color(0xFFFF4444)
                                        : Colors.white,
                                    fontSize: 58,
                                    fontWeight: FontWeight.w200,
                                    letterSpacing: -3,
                                    height: 1,
                                  ),
                                ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 48),

              // Controls
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Reset
                  _CircleButton(
                    icon: Icons.refresh_rounded,
                    onTap: _reset,
                    color: Colors.white.withAlpha(60),
                    size: 52,
                    iconSize: 22,
                  ),
                  const SizedBox(width: 28),
                  // Play / Pause
                  if (!_isFinished)
                    _CircleButton(
                      icon: _isRunning
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                      onTap: _toggle,
                      color: kGold,
                      size: 68,
                      iconSize: 34,
                    ),
                ],
              ),
            ] else ...[
              Text(
                'Choose a duration to start',
                style: TextStyle(
                  color: Colors.white.withAlpha(35),
                  fontSize: 14,
                  letterSpacing: 0.3,
                ),
              ),
            ],

            const Spacer(),

            // Close
            Padding(
              padding: const EdgeInsets.only(bottom: 28),
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  foregroundColor: kGold,
                  side: BorderSide(color: kGold.withAlpha(100)),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
                child: const Text(
                  'Close',
                  style: TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color color;
  final double size;
  final double iconSize;

  const _CircleButton({
    required this.icon,
    required this.onTap,
    required this.color,
    required this.size,
    required this.iconSize,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: color.withAlpha(120)),
          color: color.withAlpha(18),
        ),
        child: Icon(icon, color: color, size: iconSize),
      ),
    );
  }
}
