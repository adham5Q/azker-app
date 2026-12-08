import 'package:flutter/material.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _score = 0;
  int _currentQuestion = 0;

  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'كم عدد سور القرآن الكريم؟',
      'options': ['112', '114', '120', '110'],
      'answer': 1,
    },
    {
      'question': 'ما هي السورة التي تسمى قلب القرآن؟',
      'options': ['البقرة', 'الملك', 'يس', 'الكهف'],
      'answer': 2,
    },
    {
      'question': 'كم عدد ركعات صلاة الفجر؟',
      'options': ['ركعتان', 'ثلاث ركعات', 'أربع ركعات', 'ركعة واحدة'],
      'answer': 0,
    },
  ];

  void _answer(int index) {
    if (index == _questions[_currentQuestion]['answer']) {
      setState(() {
        _score += 10;
      });
    }
    if (_currentQuestion < _questions.length - 1) {
      setState(() {
        _currentQuestion++;
      });
    } else {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('نتيجة الاختبار'),
          content: Text('أحسنت! مجموع نقاطك: $_score من ${_questions.length * 10}'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  _score = 0;
                  _currentQuestion = 0;
                });
              },
              child: const Text('إعادة الاختبار'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final q = _questions[_currentQuestion];
    return Scaffold(
      appBar: AppBar(
        title: const Text('الاختبار اليومي', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF0F766E),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('السؤال ${_currentQuestion + 1} من ${_questions.length}', style: const TextStyle(fontWeight: FontWeight.bold)),
                Text('النقاط: $_score', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F766E))),
              ],
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 6)],
              ),
              child: Text(
                q['question'],
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 24),
            ...(q['options'] as List<String>).asMap().entries.map((entry) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF0F766E),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 1,
                ),
                onPressed: () => _answer(entry.key),
                child: Text(entry.value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            )),
          ],
        ),
      ),
    );
  }
}
