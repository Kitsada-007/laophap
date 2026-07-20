import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key, required this.onStart});

  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 45),
              const Text(
                'Lao Phap',
                style: TextStyle(color: AppTheme.primary, fontSize: 36, fontWeight: FontWeight.w800, letterSpacing: 3),
              ),
              const SizedBox(height: 8),
              const Text('อ่านเรื่องราวจากอดีต ผ่านหน้ากล้องของคุณ', style: TextStyle(color: Color(0xFF51515C), fontSize: 15)),
              const Spacer(),
              const SculpturePanel(),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: onStart,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 17),
                    shape: const StadiumBorder(),
                  ),
                  child: const Text('เริ่มต้นใช้งาน', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class SculpturePanel extends StatelessWidget {
  const SculpturePanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 270,
      decoration: BoxDecoration(color: const Color(0xFF383A91), borderRadius: BorderRadius.circular(18)),
      child: Stack(
        alignment: Alignment.center,
        children: [
          const Positioned(top: 24, right: 26, child: Icon(Icons.auto_awesome, color: Color(0xFFAFC4FF), size: 22)),
          Positioned(
            left: 34,
            top: 45,
            child: Transform.rotate(angle: -0.16, child: const Icon(Icons.account_balance, color: Color(0xFFD8D9D1), size: 160)),
          ),
          Positioned(
            left: 69,
            top: 100,
            child: Row(
              children: List.generate(
                2,
                (_) => Container(
                  width: 38,
                  height: 18,
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  decoration: BoxDecoration(color: const Color(0xFF303371), borderRadius: BorderRadius.circular(9)),
                ),
              ),
            ),
          ),
          const Positioned(bottom: 28, left: 28, child: Text('EXPLORE\nTHE PAST', style: TextStyle(color: Color(0xFFBFC9FF), fontSize: 13, height: 1.1, fontWeight: FontWeight.w800, letterSpacing: 1.4))),
          Positioned(bottom: -15, right: 28, child: Container(width: 72, height: 72, decoration: const BoxDecoration(color: Color(0xFFFFF09A), shape: BoxShape.circle))),
        ],
      ),
    );
  }
}
