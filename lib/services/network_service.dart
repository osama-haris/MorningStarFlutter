import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkService {
  // Singleton
  static final NetworkService _instance = NetworkService._internal();
  factory NetworkService() => _instance;
  NetworkService._internal();

  final _controller = StreamController<bool>.broadcast();
  Stream<bool> get networkStream => _controller.stream;

  late StreamSubscription<ConnectivityResult> _subscription;

  void init() {
    // initial check
    _checkConnection();

    // listen to changes
    _subscription = Connectivity().onConnectivityChanged.listen((result) {
      _controller.add(result != ConnectivityResult.none);
    }) as StreamSubscription<ConnectivityResult>;
  }

  Future<void> _checkConnection() async {
    final result = await Connectivity().checkConnectivity();
    _controller.add(result != ConnectivityResult.none);
  }

  void dispose() {
    _subscription.cancel();
    _controller.close();
  }
}

// global instance
final networkService = NetworkService();