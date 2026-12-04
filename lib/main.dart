import 'package:flutter/material.dart';
import 'core/config/app_theme.dart';
import 'features/market/presentation/market_screen.dart';
import 'features/portfolio/presentation/portfolio_screen.dart';

void main() {
  runApp(const PulseTradeApp());
}

class PulseTradeApp extends StatefulWidget {
  const PulseTradeApp({super.key});

  @override
  State<PulseTradeApp> createState() => _PulseTradeAppState();
}

class _PulseTradeAppState extends State<PulseTradeApp> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const MarketScreen(),
    const PortfolioScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PulseTrade',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: Scaffold(
        body: _screens[_currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: 'Markets'),
            BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet), label: 'Portfolio'),
          ],
        ),
      ),
    );
  }
}
