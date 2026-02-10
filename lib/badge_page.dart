import 'package:flutter/material.dart';
import 'package:jawara/auto_size_text.dart';

class BadgesPage extends StatelessWidget {
  const BadgesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Theme.of(context).textTheme.titleMediumText("My Badges"),
            SizedBox(height: 32),
            Expanded(
              child: GridView.count(
                crossAxisCount: 3,
                childAspectRatio: 1 / 1.12,
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
                children: const [
                  _HexBadge(icon: Icons.access_time, color: Color(0xFF7FE1C3)),
                  _HexBadge(icon: Icons.bar_chart, color: Color(0xFFFFE082)),
                  _HexBadge(
                    icon: Icons.sentiment_satisfied,
                    color: Color(0xFF90CAF9),
                  ),
                  _HexBadge(icon: Icons.restaurant, color: Color(0xFFFF9AA2)),
                  _HexBadge(icon: Icons.extension, color: Color(0xFF9FA8DA)),
                  _HexBadge(
                    icon: Icons.lock,
                    color: Color(0xFF9E9E9E),
                    locked: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HexBadge extends StatelessWidget {
  final IconData icon;
  final Color color;
  final bool locked;

  const _HexBadge({
    required this.icon,
    required this.color,
    this.locked = false,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: CustomPaint(
        painter: _HexPainter(color.withOpacity(locked ? 0.5 : 1)),
        child: Center(child: Icon(icon, size: 40, color: Colors.white)),
      ),
    );
  }
}

class _HexPainter extends CustomPainter {
  final Color color;
  _HexPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path();
    final w = size.width;
    final h = size.height;

    path.moveTo(w * 0.5, 0);
    path.lineTo(w, h * 0.25);
    path.lineTo(w, h * 0.75);
    path.lineTo(w * 0.5, h);
    path.lineTo(0, h * 0.75);
    path.lineTo(0, h * 0.25);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
