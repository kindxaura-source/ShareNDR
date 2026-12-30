import 'package:flutter/material.dart';

class LocalSendLogo extends StatelessWidget {
  final bool withText;
  const LocalSendLogo({required this.withText});

  @override
  Widget build(BuildContext context) {
    const mark = _ShareNdrMark();
    if (!withText) return mark;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        mark,
        const SizedBox(height: 12),
        const Text(
          'ShareNDR',
          style: TextStyle(fontSize: 36, fontWeight: FontWeight.w800, color: Color(0xFF0284C7), letterSpacing: -0.5),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 5),
        const Text(
          'Engineered by Nayandeep Roy',
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xFF64748B), letterSpacing: 0.2),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _ShareNdrMark extends StatelessWidget {
  const _ShareNdrMark();

  @override
  Widget build(BuildContext context) => const SizedBox(
        width: 220,
        height: 147,
        child: CustomPaint(painter: _ShareNdrPainter()),
      );
}

class _ShareNdrPainter extends CustomPainter {
  const _ShareNdrPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 150;
    final sy = size.height / 100;
    Offset p(double x, double y) => Offset(x * sx, y * sy);

    final speed = Paint()..color = const Color(0xFFF97316);
    for (final line in <List<double>>[
      [26, 22, 16, 6], [16, 34, 22, 6], [24, 46, 14, 6],
      [14, 58, 20, 6], [28, 70, 12, 6],
    ]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTRB(line[0] * sx, line[1] * sy, (line[0] + line[2]) * sx, (line[1] + line[3]) * sy),
          Radius.circular(3 * sx),
        ),
        speed,
      );
    }

    final sPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 17 * sx
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..shader = const LinearGradient(
        colors: [Color(0xFFFBBF24), Color(0xFFF97316), Color(0xFFEA580C)],
      ).createShader(Offset.zero & size);
    final s = Path()
      ..moveTo(p(100, 22).dx, p(100, 22).dy)
      ..lineTo(p(68, 22).dx, p(68, 22).dy)
      ..cubicTo(p(53, 22).dx, p(46, 31).dy, p(46, 31).dx, p(48, 42).dy, p(48, 42).dx, p(50, 51).dy)
      ..cubicTo(p(60, 54).dx, p(74, 56).dy, p(89, 58).dx, p(96, 65).dy, p(96, 73).dx, p(96, 73).dy)
      ..cubicTo(p(94, 84).dx, p(94, 84).dy, p(82, 88).dx, p(82, 88).dy, p(40, 88).dx, p(40, 88).dy);
    canvas.drawPath(s, sPaint);

    final arrowPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12 * sx
      ..strokeCap = StrokeCap.round
      ..shader = const LinearGradient(colors: [Color(0xFF0EA5E9), Color(0xFF1D4ED8)])
          .createShader(Offset.zero & size);
    canvas.drawLine(p(90, 22), p(122, 22), arrowPaint);
    final arrow = Path()
      ..moveTo(p(142, 22).dx, p(142, 22).dy)
      ..lineTo(p(114, 6).dx, p(114, 6).dy)
      ..lineTo(p(114, 38).dx, p(114, 38).dy)
      ..close();
    canvas.drawPath(arrow, Paint()..color = const Color(0xFF1D4ED8));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
