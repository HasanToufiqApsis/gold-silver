import 'dart:async';
import 'package:flutter_riverpod/legacy.dart';

class OTPTimerNotifier extends StateNotifier<int> {

  OTPTimerNotifier() : super(30) {
    startTimer();
  }

  Timer? _timer;

  void startTimer() {
    state = 30;
    const oneSec = Duration(seconds: 1);
    _timer?.cancel();
    _timer = Timer.periodic(
      oneSec,
          (Timer timer) {
        if (state == 0) {
          timer.cancel();
        } else {
          state--;
        }
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

