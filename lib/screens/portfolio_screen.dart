import 'package:flutter/material.dart';
import 'package:flutter_application_quizprayer/theme.dart';

class PortfolioScreen extends StatelessWidget {
  const PortfolioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Text("Lumina Analytics", 
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
        const SizedBox(height: 8),
        const Text("Real-time data orchestration platform.", style: TextStyle(color: Colors.grey)),
        const SizedBox(height: 20),
        Container(
          height: 200,
          decoration: BoxDecoration(
            color: AppTheme.backgroundLight,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Center(child: Icon(Icons.pie_chart, size: 50, color: AppTheme.primaryTeal)),
        ),
      ],
    );
  }
}