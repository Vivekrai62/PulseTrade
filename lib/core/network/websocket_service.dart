import 'dart:async';
import 'dart:math';

class WebSocketService {
  final _controller = StreamController<Map<String, dynamic>>.broadcast();
  Timer? _timer;

  Stream<Map<String, dynamic>> get marketStream => _controller.stream;

  void connect() {
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      final random = Random();
      final price = 150.0 + random.nextDouble() * 10;
      final change = (random.nextDouble() * 4) - 2;
      
      _controller.add({
        'symbol': 'AAPL',
        'price': double.parse(price.toStringAsFixed(2)),
        'change': double.parse(change.toStringAsFixed(2)),
        'timestamp': DateTime.now().toIso8601String(),
      });
    });
  }

  void disconnect() {
    _timer?.cancel();
    _controller.close();
  }
}
