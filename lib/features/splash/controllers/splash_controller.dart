import 'package:signals/signals.dart';

class SplashController {
  final Signal<bool> isStart = Signal(false);

  void init() {
    isStart.value = true;
  }
}
