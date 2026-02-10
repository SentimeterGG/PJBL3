import 'dart:ui' as ui;
import 'package:flutter/material.dart';

import 'sprite_loader.dart';
import 'sprite_painter.dart';

enum SpriteDirection { forward, backward }

class SpriteAnimation extends StatefulWidget {
  final String spritePath;
  final int fps;
  final int startFrame;
  final int endFrame;
  final int gridColumns;
  final bool playOnce;
  final VoidCallback? onFinished;
  final SpriteDirection direction;
  final Size spriteSize;

  const SpriteAnimation({
    super.key,
    required this.spritePath,
    required this.fps,
    required this.startFrame,
    required this.endFrame,
    required this.gridColumns,
    required this.spriteSize,
    this.playOnce = false,
    this.onFinished,
    this.direction = SpriteDirection.forward,
  });

  @override
  State<SpriteAnimation> createState() => _SpriteAnimationState();
}

class _SpriteAnimationState extends State<SpriteAnimation>
    with SingleTickerProviderStateMixin {
  ui.Image? sprite;
  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    final frameCount = widget.endFrame - widget.startFrame + 1;
    final duration = Duration(
      milliseconds: (1000 / widget.fps * frameCount).round(),
    );

    controller = AnimationController(vsync: this, duration: duration);

    loadSprite(widget.spritePath).then((img) {
      setState(() => sprite = img);

      if (widget.playOnce) {
        controller.forward();
      } else {
        controller.repeat();
      }
    });

    controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onFinished?.call();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (sprite == null) return const SizedBox();

    return AnimatedBuilder(
      animation: controller,
      builder: (_, _) {
        final totalFrames = widget.endFrame - widget.startFrame + 1;

        // prevent overshoot
        final t = controller.value.clamp(0.0, 0.999999);
        final offset = (t * totalFrames).floor();

        final frame = widget.direction == SpriteDirection.forward
            ? widget.startFrame + offset
            : widget.endFrame - offset;

        return CustomPaint(
          painter: SpritePainter(
            image: sprite!,
            frame: frame.clamp(widget.startFrame, widget.endFrame),
            columns: widget.gridColumns,
            spriteSize: widget.spriteSize,
          ),
          size: MediaQuery.of(context).size,
        );
      },
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
