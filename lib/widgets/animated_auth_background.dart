import 'dart:math' as math;

import 'package:flutter/material.dart';

class AnimatedAuthBackground extends StatefulWidget {
  final Widget child;

  const AnimatedAuthBackground({
    super.key,
    required this.child,
  });

  @override
  State<AnimatedAuthBackground> createState() => _AnimatedAuthBackgroundState();
}

class _AnimatedAuthBackgroundState extends State<AnimatedAuthBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF101827),
                Color(0xFF123A63),
                Color(0xFF1E88E5),
              ],
            ),
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: _AuthBackgroundPainter(_controller.value),
                ),
              ),
              Positioned.fill(child: widget.child),
            ],
          ),
        );
      },
    );
  }
}

class _AuthBackgroundPainter extends CustomPainter {
  final double progress;

  _AuthBackgroundPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    _drawCircle(
      canvas,
      size,
      baseX: 0.15,
      baseY: 0.18,
      radius: 90,
      color: Colors.white.withValues(alpha: 0.10),
      phase: 0,
    );
    _drawCircle(
      canvas,
      size,
      baseX: 0.86,
      baseY: 0.26,
      radius: 130,
      color: Colors.lightBlueAccent.withValues(alpha: 0.16),
      phase: 0.33,
    );
    _drawCircle(
      canvas,
      size,
      baseX: 0.22,
      baseY: 0.82,
      radius: 120,
      color: Colors.indigoAccent.withValues(alpha: 0.18),
      phase: 0.66,
    );
    _drawCircle(
      canvas,
      size,
      baseX: 0.92,
      baseY: 0.88,
      radius: 80,
      color: Colors.cyanAccent.withValues(alpha: 0.12),
      phase: 0.9,
    );

    final linePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.08)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    for (var i = 0; i < 8; i++) {
      final y = size.height * (0.15 + i * 0.11);
      final wave = math.sin((progress * math.pi * 2) + i) * 18;
      final path = Path()
        ..moveTo(-20, y + wave)
        ..quadraticBezierTo(
          size.width * 0.5,
          y - 36 - wave,
          size.width + 20,
          y + wave,
        );
      canvas.drawPath(path, linePaint);
    }
  }

  void _drawCircle(
      Canvas canvas,
      Size size, {
        required double baseX,
        required double baseY,
        required double radius,
        required Color color,
        required double phase,
      }) {
    final angle = (progress + phase) * math.pi * 2;
    final offset = Offset(
      size.width * baseX + math.cos(angle) * 22,
      size.height * baseY + math.sin(angle) * 28,
    );

    final paint = Paint()
      ..color = color
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 20);

    canvas.drawCircle(offset, radius, paint);
  }

  @override
  bool shouldRepaint(covariant _AuthBackgroundPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}