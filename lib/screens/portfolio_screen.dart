import 'package:flutter/material.dart';
import '../theme.dart';

class PortfolioScreen extends StatelessWidget {
  const PortfolioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Text("Portfolio", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
        const Text("A curated selection of digital experiences.", style: TextStyle(color: Colors.grey)),
        const SizedBox(height: 24),
        _buildPortfolioCard("Youtube Analytics", "Real-time data orchestration platform.", Icons.analytics, true),
        const SizedBox(height: 24),
        _buildPortfolioCard("Clip AI Tools", "A minimalist wellness tracker.", Icons.phone_android, false),
      ],
    );
  }

  Widget _buildPortfolioCard(String title, String desc, IconData icon, bool featured) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.shade200)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 180, width: double.infinity,
            decoration: BoxDecoration(color: const Color(0xFF1A2226), borderRadius: const BorderRadius.vertical(top: Radius.circular(20))),
            child: featured ? const Center(child: Text("FEATURED", style: TextStyle(color: Colors.white, fontSize: 10))) : null,
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(desc, style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 12),
                const Text("View Details →", style: TextStyle(color: AppTheme.primaryTeal, fontWeight: FontWeight.bold)),
              ],
            ),
          )
        ],
      ),
    );
  }
}