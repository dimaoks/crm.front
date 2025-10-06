import 'dart:math' as math;

import 'package:flutter/material.dart';

class PlatformProgressIndicator extends StatefulWidget {
  const PlatformProgressIndicator({
    super.key,
    this.color,
    this.size = 40.0,
    this.lineCount = 12,
    this.lineWidth = 2.0,
    this.lineLength = 8.0,
    this.duration = const Duration(milliseconds: 900),
  });

  final Color? color;

  final double size;

  final int lineCount;

  final double lineWidth;

  final double lineLength;

  final Duration duration;

  @override
  State<PlatformProgressIndicator> createState() => _PlatformProgressIndicatorState();
}

class _PlatformProgressIndicatorState extends State<PlatformProgressIndicator> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)..repeat();
  }

  @override
  void didUpdateWidget(PlatformProgressIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration) {
      _controller.duration = widget.duration;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.color ?? Theme.of(context).colorScheme.primary;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) => SizedBox.square(
        dimension: widget.size,
        child: CustomPaint(
          painter: _ProgressPainter(
            color: color,
            lineCount: widget.lineCount,
            lineWidth: widget.lineWidth,
            lineLength: widget.lineLength,
            progress: _controller.value,
          ),
        ),
      ),
    );
  }
}

class _ProgressPainter extends CustomPainter {
  final Color color;
  final int lineCount;
  final double lineWidth;
  final double lineLength;
  final double progress;

  _ProgressPainter({
    required this.color,
    required this.lineCount,
    required this.lineWidth,
    required this.lineLength,
    required this.progress,
  });

  late final painter = Paint()
    ..color = color
    ..strokeWidth = lineWidth
    ..strokeCap = StrokeCap.round
    ..style = PaintingStyle.stroke;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - lineLength) / 2;

    final invisibleLineIndex = (progress * lineCount).floor() % lineCount;

    for (int i = 0; i < lineCount; i++) {
      if (i == invisibleLineIndex) continue;

      final angle = 2 * math.pi * i / lineCount;

      final innerPoint = Offset(center.dx + radius * math.cos(angle), center.dy + radius * math.sin(angle));

      final outerPoint = Offset(
        center.dx + (radius + lineLength) * math.cos(angle),
        center.dy + (radius + lineLength) * math.sin(angle),
      );

      canvas.drawLine(innerPoint, outerPoint, painter);
    }
  }

  @override
  bool shouldRepaint(_ProgressPainter oldPainter) =>
      oldPainter.progress != progress ||
      oldPainter.color != color ||
      oldPainter.lineCount != lineCount ||
      oldPainter.lineWidth != lineWidth ||
      oldPainter.lineLength != lineLength;
}
