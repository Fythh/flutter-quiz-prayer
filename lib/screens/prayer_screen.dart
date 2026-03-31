import 'package:flutter/material.dart';
import 'package:flutter_application_quizprayer/theme.dart';
import 'package:flutter_application_quizprayer/services/prayer_service.dart';

class PrayerScreen extends StatelessWidget {
  const PrayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>>(
      future: PrayerService().getPrayerTimes(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(color: AppTheme.primaryTeal));
        }
        if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        }

        final times = snapshot.data!;
        return ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppTheme.primaryTeal,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Text("NEXT PRAYER: DHUHR", style: TextStyle(color: Colors.white70, fontSize: 12)),
                  const SizedBox(height: 8),
                  Text(times['Dhuhr'], style: const TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text("Jakarta, Indonesia", style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildPrayerTile("Fajr", times['Fajr']),
            _buildPrayerTile("Dhuhr", times['Dhuhr']),
            _buildPrayerTile("Asr", times['Asr']),
            _buildPrayerTile("Maghrib", times['Maghrib']),
            _buildPrayerTile("Isha", times['Isha']),
          ],
        );
      },
    );
  }

  Widget _buildPrayerTile(String name, String time) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.backgroundLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Text(time, style: const TextStyle(color: AppTheme.primaryTeal, fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }
}