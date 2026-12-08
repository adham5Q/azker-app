import 'package:flutter/material.dart';

class TrackerScreen extends StatefulWidget {
  const TrackerScreen({super.key});

  @override
  State<TrackerScreen> createState() => _TrackerScreenState();
}

class _TrackerScreenState extends State<TrackerScreen> {
  final Map<String, bool> _prayers = {
    'الفجر': false,
    'الظهر': false,
    'العصر': false,
    'المغرب': false,
    'العشاء': false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تتبّع الصلوات', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF0F766E),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'صلوات اليوم',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF0F766E)),
          ),
          const SizedBox(height: 12),
          ..._prayers.keys.map((prayer) => CheckboxListTile(
            title: Text(prayer, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            value: _prayers[prayer],
            activeColor: const Color(0xFF0F766E),
            onChanged: (val) {
              setState(() {
                _prayers[prayer] = val ?? false;
              });
            },
            secondary: Icon(
              _prayers[prayer]! ? Icons.check_circle : Icons.circle_outlined,
              color: _prayers[prayer]! ? const Color(0xFF0F766E) : Colors.grey,
            ),
          )),
        ],
      ),
    );
  }
}
