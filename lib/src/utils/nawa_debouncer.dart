import 'dart:async';
import 'package:flutter/foundation.dart';

/// Simple debouncer to prevent rapid double-taps or excessive search calls.
class NawaDebouncer {
  final Duration delay;
  Timer? _timer;

  NawaDebouncer({this.delay = const Duration(milliseconds: 300)});

  void run(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(delay, action);
  }

  void dispose() {
    _timer?.cancel();
  }
}
