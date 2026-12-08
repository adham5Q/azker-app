import 'package:flutter/material.dart';

class QiblaScreen extends StatelessWidget {
  const QiblaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('اتجاه القبلة', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF0F766E),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFC9A24B), width: 4),
                color: Colors.white,
                boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 10)],
              ),
              child: const Stack(
                alignment: Alignment.center,
                children: [
                  Icon(Icons.navigation, size: 80, color: Color(0xFF0F766E)),
                  Positioned(top: 15, child: Text('شمال', style: TextStyle(fontWeight: FontWeight.bold))),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'أنت توجه نحو الكعبة المشرفة (مكة المكرمة)',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F766E)),
            ),
            const SizedBox(height: 8),
            const Text(
              'الزاوية: 135° جنوب شرق',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
