import 'package:flutter/material.dart';

class ShopyLoulouLogo extends StatelessWidget {
  const ShopyLoulouLogo({super.key, this.size = 180});
  final double size;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // --- LOGO (sac + panier)
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFFF5F6D), // rose
                Color(0xFFFFA06D), // orange
                Color(0xFF7B61FF), // violet
                Color(0xFF00D2FF), // bleu/turquoise
              ],
            ),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // --- Icône panier (dessinée à la main)
              CustomPaint(
                size: Size(size * 0.7, size * 0.7),
                painter: _CartPainter(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        // --- TEXTE LOGO
        const Text(
          "Shopyloulou",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w700,
            color: Color(0xFF101828),
          ),
        ),
      ],
    );
  }
}

// 🎨 Dessin du panier
class _CartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = size.width * 0.08
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Panier rectangulaire
    final rectPath = Path()
      ..moveTo(size.width * 0.15, size.height * 0.45)
      ..lineTo(size.width * 0.85, size.height * 0.45)
      ..lineTo(size.width * 0.75, size.height * 0.75)
      ..lineTo(size.width * 0.25, size.height * 0.75)
      ..close();
    canvas.drawPath(rectPath, paint);

    // 2 roues
    final wheelPaint = Paint()..color = Colors.white;
    canvas.drawCircle(
        Offset(size.width * 0.35, size.height * 0.83), size.width * 0.07, wheelPaint);
    canvas.drawCircle(
        Offset(size.width * 0.65, size.height * 0.83), size.width * 0.07, wheelPaint);

    // Poignée
    canvas.drawArc(
      Rect.fromLTWH(size.width * 0.20, size.height * 0.05,
          size.width * 0.60, size.height * 0.40),
      3.14, 3.14, // demi-cercle
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}