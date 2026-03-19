import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../models/player.dart';

class PropertyDialog extends StatefulWidget {
  final Player player;
  final List<Player> players;
  final VoidCallback onChanged;
  final bool isGameMode;

  const PropertyDialog({
    super.key,
    required this.player,
    required this.players,
    required this.onChanged,
    this.isGameMode = false,
  });

  @override
  State<PropertyDialog> createState() => _PropertyDialogState();
}

class _PropertyDialogState extends State<PropertyDialog> {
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
          color: kFelt,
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
              'Player Settings',
              style: TextStyle(
                color: kGold,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 22),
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
                          'Only one per game',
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
            if (widget.isGameMode) ...[
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: TextButton.icon(
                  onPressed: () {
                    widget.player.hearts = 0;
                    widget.onChanged();
                  },
                  icon: Icon(Icons.refresh_rounded,
                      size: 15, color: Colors.white.withAlpha(80)),
                  label: Text(
                    'Reset Score',
                    style: TextStyle(
                      color: Colors.white.withAlpha(80),
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ],
            const SizedBox(height: 8),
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
                child: const Text('Done'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
