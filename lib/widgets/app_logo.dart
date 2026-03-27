import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AppLogo extends StatelessWidget {
  final double size;

  const AppLogo({
    Key? key,
    this.size = 120.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppTheme.circleColor.withOpacity(0.3),
      ),
      child: Center(
        child: CustomPaint(
          size: Size(size * 0.6, size * 0.6),
          painter: LogoPainter(),
        ),
      ),
    );
  }
}

class LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = AppTheme.primaryGradient.createShader(
        Rect.fromLTWH(0, 0, size.width, size.height),
      )
      ..style = PaintingStyle.fill;

    final path = Path();
    
    // Drawing letter A
    final double midX = size.width / 2;
    final double topY = 0;
    final double bottomY = size.height;
    
    // Left line of A
    path.moveTo(0, bottomY);
    path.lineTo(midX, topY);
    
    // Right line of A
    path.lineTo(size.width, bottomY);
    
    // Cross bar of A
    final crossBarY = size.height * 0.6;
    path.moveTo(size.width * 0.25, crossBarY);
    path.lineTo(size.width * 0.75, crossBarY);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}