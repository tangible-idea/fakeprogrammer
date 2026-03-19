import 'package:flutter/material.dart';
import '../constants/colors.dart';

class TopicCard extends StatelessWidget {
  final Map<String, String> topic;

  const TopicCard({super.key, required this.topic});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF161B22), Color(0xFF0D1117), Color(0xFF090D12)],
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
                  padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 60),
                  child: Row(
                    children: [
                      Expanded(
                        child: Divider(color: kGold.withAlpha(76), thickness: 1),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text('✦',
                            style: TextStyle(color: kGold.withAlpha(128), fontSize: 12)),
                      ),
                      Expanded(
                        child: Divider(color: kGold.withAlpha(76), thickness: 1),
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
