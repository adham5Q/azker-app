import 'package:flutter/material.dart';
import 'azkar_data.dart';
import 'them.dart';
import 'azkar_screen.dart';

class _Category {
  final String title;
  final IconData icon;

  const _Category(this.title, this.icon);
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<_Category> _items = [
    _Category('أذكار الصباح', Icons.wb_sunny_outlined),
    _Category('أذكار المساء', Icons.nights_stay_outlined),
    _Category('أذكار بعد الصلاة', Icons.mosque_outlined),
    _Category('أذكار النوم', Icons.bedtime_outlined),
    _Category('أذكار الاستيقاظ', Icons.alarm_outlined),
    _Category('المسبحة', Icons.touch_app_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: GridView.count(
              padding: const EdgeInsets.all(20),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: _items
                  .map((item) => _buildCard(context, item))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 64, 24, 32),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [AppColors.emerald, AppColors.emeraldDark],
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(36),
          bottomRight: Radius.circular(36),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'السلام عليكم',
            style: TextStyle(color: AppColors.gold, fontSize: 16),
          ),
          const SizedBox(height: 6),
          const Text(
            'أذكار المسلم',
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          Container(
            width: 60,
            height: 3,
            decoration: BoxDecoration(
              color: AppColors.gold,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(BuildContext context, _Category item) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.gold.withValues(alpha: 0.35),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.emerald.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(24),
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () {
            if (item.title == 'أذكار الصباح') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AzkarScreen(
                    title: item.title,
                    azkar: AzkarData.morning,
                  ),
                ),
              );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(item.title)),
              );
            }
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.emerald.withValues(alpha: 0.10),
                  shape: BoxShape.circle,
                ),
                child: Icon(item.icon, size: 36, color: AppColors.emerald),
              ),
              const SizedBox(height: 14),
              Text(
                item.title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.emeraldDark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
