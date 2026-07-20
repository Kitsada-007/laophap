import 'dart:math' as math;

import 'package:flutter/material.dart';

class ScannerScreen extends StatelessWidget {
  const ScannerScreen({super.key, required this.hasResult, required this.onClose, required this.onScan});

  final bool hasResult;
  final VoidCallback onClose;
  final VoidCallback onScan;

  @override
  Widget build(BuildContext context) {
    final frameColor = hasResult ? const Color(0xFFB44A54) : const Color(0xFF60996D);
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          const Positioned.fill(child: NewspaperView()),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    children: [
                      RoundIconButton(icon: Icons.close, label: 'ปิด', onPressed: onClose),
                      const Spacer(),
                      const Text('LAO PHAP · SCAN', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.3)),
                      const Spacer(),
                      const RoundIconButton(icon: Icons.flash_on, label: 'แฟลช'),
                    ],
                  ),
                ),
                const Spacer(),
                ScanFrame(color: frameColor, hasResult: hasResult),
                const Spacer(),
                CameraControls(hasResult: hasResult, onScan: onScan),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ScanFrame extends StatelessWidget {
  const ScanFrame({super.key, required this.color, required this.hasResult});
  final Color color;
  final bool hasResult;

  @override
  Widget build(BuildContext context) => Container(
        height: 100,
        margin: const EdgeInsets.symmetric(horizontal: 30),
        decoration: BoxDecoration(border: Border.all(color: color, width: 3), borderRadius: BorderRadius.circular(4)),
        child: Align(
          alignment: Alignment.topRight,
          child: Container(
            color: color,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Text(hasResult ? 'พบคำอธิบาย' : 'จัดหน้าให้อยู่ในกรอบ', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
          ),
        ),
      );
}

class RoundIconButton extends StatelessWidget {
  const RoundIconButton({super.key, required this.icon, required this.label, this.onPressed});
  final IconData icon;
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => IconButton(
        tooltip: label,
        onPressed: onPressed,
        style: IconButton.styleFrom(backgroundColor: Colors.black54, foregroundColor: Colors.white),
        icon: Icon(icon),
      );
}

class CameraControls extends StatelessWidget {
  const CameraControls({super.key, required this.hasResult, required this.onScan});
  final bool hasResult;
  final VoidCallback onScan;

  @override
  Widget build(BuildContext context) => Container(
        color: const Color(0xFFF7F7F4),
        padding: const EdgeInsets.fromLTRB(26, 17, 26, 26),
        child: Column(
          children: [
            Text(hasResult ? 'แตะชัตเตอร์เพื่อสแกนใหม่' : 'สแกนหน้าหนังสือพิมพ์', style: const TextStyle(color: Color(0xFF393939), fontSize: 14, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Icon(Icons.photo_library_outlined, color: Color(0xFF444444)),
                Semantics(
                  label: 'สแกนภาพ',
                  button: true,
                  child: InkWell(
                    onTap: onScan,
                    borderRadius: BorderRadius.circular(50),
                    child: Container(
                      width: 67,
                      height: 67,
                      decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: const Color(0xFF303030), width: 3)),
                      padding: const EdgeInsets.all(5),
                      child: const DecoratedBox(decoration: BoxDecoration(color: Color(0xFF303030), shape: BoxShape.circle)),
                    ),
                  ),
                ),
                const Icon(Icons.cameraswitch_outlined, color: Color(0xFF444444)),
              ],
            ),
          ],
        ),
      );
}

class NewspaperView extends StatelessWidget {
  const NewspaperView({super.key});
  @override
  Widget build(BuildContext context) => CustomPaint(painter: NewspaperPainter(), child: const SizedBox.expand());
}

class NewspaperPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = const Color(0xFFDAD6CA));
    final ink = Paint()..color = const Color(0xFF202020);
    final muted = Paint()..color = const Color(0xFF77736C);
    final random = math.Random(7);
    for (var y = 75.0; y < size.height - 160; y += 15) {
      for (var x = 15.0; x < size.width; x += 8) {
        canvas.drawRect(Rect.fromLTWH(x, y, 2 + random.nextDouble() * 7, 4), muted);
      }
    }
    canvas.drawRect(Rect.fromLTWH(16, 110, size.width * .42, 120), ink);
    canvas.drawRect(Rect.fromLTWH(size.width * .56, 130, size.width * .29, 88), ink);
    canvas.drawCircle(Offset(size.width * .74, 286), 47, ink);
    canvas.drawRect(Rect.fromLTWH(18, 255, size.width * .43, 65), ink);
    final headline = TextPainter(text: const TextSpan(text: 'ຂ່າວ ວັດທະນະທຳ\nCULTURAL ARCHIVE', style: TextStyle(color: Colors.black, fontWeight: FontWeight.w900, fontSize: 21, height: .9)), textDirection: TextDirection.ltr)..layout(maxWidth: size.width - 32);
    headline.paint(canvas, const Offset(16, 38));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
