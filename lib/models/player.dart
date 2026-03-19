import 'package:flutter/material.dart';

class Player {
  final int id;
  Offset position;
  Color color;
  bool isPM;
  int hearts;

  Player({
    required this.id,
    required this.position,
    required this.color,
    this.isPM = false,
    this.hearts = 5,
  });
}
