import 'package:flutter/material.dart';
import 'package:flutter_application_quizprayer/theme.dart';
import 'package:flutter_application_quizprayer/screens/home_screen.dart';
import 'package:flutter_application_quizprayer/screens/calculator_screen.dart';
import 'package:flutter_application_quizprayer/screens/portfolio_screen.dart';
import 'package:flutter_application_quizprayer/screens/prayer_screen.dart';

void main() => runApp(const DigitalAtelierApp());

class DigitalAtelierApp extends StatelessWidget {
  const DigitalAtelierApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  // Halaman-halaman sesuai urutan di Figma
  final List<Widget> _pages = [
    const HomeScreen(),
    const CalculatorScreen(),
    const PortfolioScreen(),
    const PrayerScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.menu),
        title: const Text("The Digital Atelier", 
          style: TextStyle(color: AppTheme.primaryTeal, fontWeight: FontWeight.bold, fontSize: 18)),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(
              radius: 16, 
              backgroundColor: AppTheme.primaryTeal,
              child: Icon(Icons.person, size: 18, color: Colors.white),
            ),
          )
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: Colors.grey.shade200)),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppTheme.primaryTeal,
          unselectedItemColor: Colors.grey,
          elevation: 0,
          onTap: (index) => setState(() => _selectedIndex = index),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.calculate_outlined), activeIcon: Icon(Icons.calculate), label: 'Calculator'),
            BottomNavigationBarItem(icon: Icon(Icons.pie_chart_outline), activeIcon: Icon(Icons.pie_chart), label: 'Portfolio'),
            BottomNavigationBarItem(icon: Icon(Icons.access_time), activeIcon: Icon(Icons.access_time_filled), label: 'Prayer'),
          ],
        ),
      ),
    );
  }
}