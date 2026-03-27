import 'package:flutter/material.dart';
import 'dart:math' as math;

class NoInternetIcon extends StatelessWidget {
  final double size;
  final Color color;

  const NoInternetIcon({
    Key? key,
    this.size = 100,
    this.color = Colors.grey,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: NoInternetIconPainter(color: color),
      ),
    );
  }
}

class NoInternetIconPainter extends CustomPainter {
  final Color color;

  NoInternetIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.08
      ..strokeCap = StrokeCap.round;

    // رسم السحابة
    final path = Path();
    
    // قاعدة السحابة
    path.moveTo(size.width * 0.2, size.height * 0.6);
    path.quadraticBezierTo(
      size.width * 0.1,
      size.height * 0.6,
      size.width * 0.1,
      size.height * 0.5,
    );
    
    // الجزء العلوي من السحابة
    path.quadraticBezierTo(
      size.width * 0.1,
      size.height * 0.3,
      size.width * 0.3,
      size.height * 0.3,
    );
    path.quadraticBezierTo(
      size.width * 0.4,
      size.height * 0.1,
      size.width * 0.6,
      size.height * 0.1,
    );
    path.quadraticBezierTo(
      size.width * 0.8,
      size.height * 0.1,
      size.width * 0.9,
      size.height * 0.3,
    );
    path.quadraticBezierTo(
      size.width * 1.0,
      size.height * 0.4,
      size.width * 0.9,
      size.height * 0.5,
    );
    path.quadraticBezierTo(
      size.width * 0.9,
      size.height * 0.6,
      size.width * 0.8,
      size.height * 0.6,
    );

    canvas.drawPath(path, paint);

    // رسم الخط المائل (علامة عدم الاتصال)
    paint.color = color.withOpacity(0.8);
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.rotate(-math.pi / 4);
    canvas.drawLine(
      Offset(-size.width * 0.3, 0),
      Offset(size.width * 0.3, 0),
      paint,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}