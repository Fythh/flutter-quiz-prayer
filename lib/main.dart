import 'package:flutter/material.dart';
import 'theme.dart';
import 'screens/home_screen.dart';
import 'screens/calculator_screen.dart';
import 'screens/portfolio_screen.dart';
import 'screens/prayer_screen.dart';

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
  final List<Widget> _pages = [const HomeScreen(), const CalculatorScreen(), const PortfolioScreen(), const PrayerScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.menu),
        title: Text(_getTabName(), style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryTeal)),
        actions: const [Padding(padding: EdgeInsets.only(right: 16), child: CircleAvatar(radius: 18, backgroundColor: AppTheme.primaryTeal, child: Icon(Icons.person, color: Colors.white, size: 20)))],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppTheme.primaryTeal,
        onTap: (i) => setState(() => _selectedIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.calculate_outlined), label: 'Calculator'),
          BottomNavigationBarItem(icon: Icon(Icons.pie_chart_outline), label: 'Portfolio'),
          BottomNavigationBarItem(icon: Icon(Icons.access_time), label: 'Prayer Times'),
        ],
      ),
    );
  }

  String _getTabName() {
    if (_selectedIndex == 0) return "The Digital Atelier";
    if (_selectedIndex == 1) return "Calculator";
    if (_selectedIndex == 2) return "Portfolio";
    return "Prayer Times";
  }
}