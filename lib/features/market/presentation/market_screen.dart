import 'package:flutter/material.dart';
import '../../../core/config/app_colors.dart';
import '../../../core/network/websocket_service.dart';

class MarketScreen extends StatefulWidget {
  const MarketScreen({super.key});

  @override
  State<MarketScreen> createState() => _MarketScreenState();
}

class _MarketScreenState extends State<MarketScreen> {
  final WebSocketService _wsService = WebSocketService();
  double _currentPrice = 154.20;
  double _priceChange = 1.25;

  @override
  void initState() {
    super.initState();
    _wsService.connect();
    _wsService.marketStream.listen((data) {
      if (mounted) {
        setState(() {
          _currentPrice = data['price'];
          _priceChange = data['change'];
        });
      }
    });
  }

  @override
  void dispose() {
    _wsService.disconnect();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PulseTrade Markets', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('AAPL', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      SizedBox(height: 4),
                      Text('Apple Inc. • NASDAQ', style: TextStyle(color: AppColors.textSecondary)),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('\$_currentPrice', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(
                        '${_priceChange >= 0 ? '+' : ''}\$_priceChange%',
                        style: TextStyle(
                          color: _priceChange >= 0 ? AppColors.profit : AppColors.loss,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
