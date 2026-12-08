import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'zaker.dart';

class AzkarScreen extends StatefulWidget {
  final String title;
  final List<dynamic> azkar;

  const AzkarScreen({
    super.key,
    required this.title,
    required this.azkar,
  });

  @override
  State<AzkarScreen> createState() => _AzkarScreenState();
}

class _AzkarScreenState extends State<AzkarScreen> {
  late List<int> _remaining;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _remaining = widget.azkar.map((z) => (z as Zikr).count).toList();
  }

  void _tapCurrent() {
    if (_currentIndex < widget.azkar.length) {
      if (_remaining[_currentIndex] > 0) {
        HapticFeedback.lightImpact();
        setState(() {
          _remaining[_currentIndex]--;
          if (_remaining[_currentIndex] == 0 && _currentIndex < widget.azkar.length - 1) {
            _currentIndex++;
          }
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    bool allCompleted = _remaining.every((count) => count == 0);
    final Zikr currentZikr = widget.azkar[_currentIndex] as Zikr;
    final int left = _remaining[_currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF0F766E),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
      ),
      body: allCompleted
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.check_circle, size: 80, color: Color(0xFF0F766E)),
                  const SizedBox(height: 16),
                  const Text(
                    'تقبل الله طاعتكم!',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'أتممت قراءة جميع الأذكار بنجاح',
                    style: TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0F766E),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                    onPressed: () {
                      setState(() {
                        _remaining = widget.azkar.map((z) => (z as Zikr).count).toList();
                        _currentIndex = 0;
                      });
                    },
                    child: const Text('إعادة البدء'),
                  ),
                ],
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  // Progress indicator
                  LinearProgressIndicator(
                    value: (_currentIndex + 1) / widget.azkar.length,
                    backgroundColor: Colors.teal.shade50,
                    color: const Color(0xFF0F766E),
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'الذكر ${_currentIndex + 1} من ${widget.azkar.length}',
                    style: const TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  // Active Zikr Card
                  GestureDetector(
                    onTap: _tapCurrent,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(28),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF0F766E).withValues(alpha: 0.15),
                            blurRadius: 15,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            currentZikr.text,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 22,
                              height: 1.8,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (currentZikr.virtue != null) ...[
                            const SizedBox(height: 16),
                            Text(
                              currentZikr.virtue!,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF0F766E),
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                          const SizedBox(height: 30),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                            decoration: BoxDecoration(
                              color: const Color(0xFF0F766E),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Text(
                              '$left',
                              style: const TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'اضغط في أي مكان للاستمرار',
                            style: TextStyle(fontSize: 12, color: Colors.black54),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(),
                ],
              ),
            ),
    );
  }
}
