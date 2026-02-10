import 'dart:ui' as ui;
import 'package:flutter/material.dart';

class SpritePainter extends CustomPainter {
  final ui.Image image;
  final int frame;
  final int columns;
  final Size spriteSize; // 👈 NEW

  SpritePainter({
    required this.image,
    required this.frame,
    required this.columns,
    required this.spriteSize,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final col = frame % columns;
    final row = frame ~/ columns;

    final src = Rect.fromLTWH(
      col * spriteSize.width,
      row * spriteSize.height,
      spriteSize.width,
      spriteSize.height,
    );

    // preserve aspect ratio (contain)
    final scale = (size.width / spriteSize.width).clamp(
      0.0,
      size.height / spriteSize.height,
    );

    final dstWidth = spriteSize.width * scale;
    final dstHeight = spriteSize.height * scale;

    final dst = Rect.fromCenter(
      center: size.center(Offset.zero),
      width: dstWidth,
      height: dstHeight,
    );

    canvas.drawImageRect(image, src, dst, Paint());
  }

  @override
  bool shouldRepaint(covariant SpritePainter old) {
    return old.frame != frame || old.spriteSize != spriteSize;
  }
}
