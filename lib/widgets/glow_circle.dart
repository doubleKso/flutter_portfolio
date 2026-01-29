import 'package:flutter/material.dart';

class GlowCircle extends StatelessWidget {
  final double size;
  final Color color;
  final double opacity;
  final double blur;

  const GlowCircle({
    super.key,
    required this.size,
    required this.color,
    this.opacity = 0.1,
    this.blur = 24,
  });

  @override
  Widget build(BuildContext context) {
    final glowColor = color.withOpacity(opacity);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: glowColor,
        boxShadow: [
          BoxShadow(
            color: glowColor,
            blurRadius: blur,
            spreadRadius: blur * 0.3,
          ),
        ],
      ),
    );
  }
}