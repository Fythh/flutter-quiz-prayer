import 'package:flutter/material.dart';
import '../theme.dart';
import '../services/prayer_service.dart';

class PrayerScreen extends StatelessWidget {
  const PrayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>>(
      future: PrayerService().getPrayerTimes(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
        final times = snapshot.data ?? {};

        return ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(color: AppTheme.primaryTeal, borderRadius: BorderRadius.circular(24)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("NEXT PRAYER: DHUHR", style: TextStyle(color: Colors.white70, fontSize: 12)),
                  const Text("12:34 PM", style: TextStyle(color: Colors.white, fontSize: 42, fontWeight: FontWeight.bold)),
                  const Text("in 2 hours and 15 minutes", style: TextStyle(color: Colors.white70)),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                    child: const Row(
                      children: [
                        Icon(Icons.location_on, color: Colors.white, size: 16),
                        SizedBox(width: 8),
                        Text("Jakarta, Indonesia", style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildPrayerTile("Fajr", times['Fajr'] ?? "04:12 AM", false),
            _buildPrayerTile("Sunrise", times['Sunrise'] ?? "05:48 AM", false),
            _buildPrayerTile("Dhuhr", times['Dhuhr'] ?? "12:34 PM", true),
            _buildPrayerTile("Asr", times['Asr'] ?? "04:22 PM", false),
            _buildPrayerTile("Maghrib", times['Maghrib'] ?? "06:12 PM", false),
          ],
        );
      },
    );
  }

  Widget _buildPrayerTile(String name, String time, bool active) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: active ? Colors.white : AppTheme.bgLight,
        borderRadius: BorderRadius.circular(16),
        border: active ? Border.all(color: AppTheme.primaryTeal, width: 2) : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name, style: TextStyle(fontWeight: active ? FontWeight.bold : FontWeight.normal)),
          Text(time, style: TextStyle(fontWeight: FontWeight.bold, color: active ? AppTheme.primaryTeal : AppTheme.textDark)),
        ],
      ),
    );
  }
}