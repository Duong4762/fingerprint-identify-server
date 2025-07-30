import 'package:flutter/material.dart';
import 'package:veconnect/gen/app_size.dart';

class DashLine extends StatelessWidget {
  const DashLine({
    super.key,
    this.color,
    this.dashWidth,
    this.dashSpace,
    this.strokeWidth,
  });

  final Color? color;
  final double? dashWidth;
  final double? dashSpace;
  final double? strokeWidth;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DashLinePainter(
        color: color ?? Colors.black,
        dashWidth: 2,
        dashSpace: AppSize.size4,
        strokeWidth: strokeWidth,
      ),
    );
  }
}


/// Drawer line with params
/// Vertical is offset  y = 0
class _DashLinePainter extends CustomPainter {
  _DashLinePainter({
     Color color = Colors.red,
     double dashWidth = 5.0,
    double dashSpace = 5.0,
    strokeWidth,
  })  : _color = color,
        _dashWidth = dashWidth,
        _dashSpace = dashSpace,
        _strokeWidth = strokeWidth ?? 1.0;

  final Color _color;
  final double _dashWidth;
  final double _dashSpace;
  final double _strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = _color
      ..strokeWidth = _strokeWidth;

    var max = size.width;
    var startX = 0.0;
    while (max >= 0) {
      canvas.drawLine(Offset(startX, 0), Offset(startX + _dashWidth, 0), paint);
      final space = (_dashSpace + _dashWidth);
      startX += space;
      max -= space;
    }
  }

  @override
  bool shouldRepaint(_DashLinePainter oldDelegate) {
    return _color != oldDelegate._color ||
        _dashWidth != oldDelegate._dashWidth ||
        _dashSpace != oldDelegate._dashSpace ||
        _strokeWidth != oldDelegate._strokeWidth;
  }
}