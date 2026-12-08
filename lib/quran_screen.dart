import 'package:flutter/material.dart';
import 'quran_data.dart';

class QuranScreen extends StatefulWidget {
  const QuranScreen({super.key});

  @override
  State<QuranScreen> createState() => _QuranScreenState();
}

class _QuranScreenState extends State<QuranScreen> {
  double _fontSize = 24.0;
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final filteredSurahs = QuranData.surahs
        .where((s) => s['name'].toString().contains(_searchQuery))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('المصحف الشريف (114 سورة)', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF0F766E),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.text_increase, color: Colors.white),
            onPressed: () => setState(() => _fontSize = (_fontSize < 36) ? _fontSize + 2 : _fontSize),
          ),
          IconButton(
            icon: const Icon(Icons.text_decrease, color: Colors.white),
            onPressed: () => setState(() => _fontSize = (_fontSize > 16) ? _fontSize - 2 : _fontSize),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'ابحث عن سورة...',
                prefixIcon: const Icon(Icons.search, color: Color(0xFF0F766E)),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (val) => setState(() => _searchQuery = val),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filteredSurahs.length,
              itemBuilder: (context, index) {
                final surah = filteredSurahs[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 4)],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFF0F766E).withValues(alpha: 0.1),
                      child: Text('${surah['number']}', style: const TextStyle(color: Color(0xFF0F766E), fontWeight: FontWeight.bold)),
                    ),
                    title: Text(surah['name'], style: TextStyle(fontSize: _fontSize * 0.8, fontWeight: FontWeight.bold)),
                    subtitle: Text('${surah['type']} • ${surah['ayahs']} آية'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Color(0xFF0F766E)),
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: Text(surah['name'], textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold)),
                          content: Text(
                            'هنا يتم عرض آيات ${surah['name']} كاملة بخط عثماني واضح.\nعدد الآيات: ${surah['ayahs']}\nنوع السورة: ${surah['type']}',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: _fontSize, height: 1.8),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('إغلاق'),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
