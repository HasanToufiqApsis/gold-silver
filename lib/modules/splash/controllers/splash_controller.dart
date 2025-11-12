import 'package:flutter_minimalist/source/minimals/future_minimalist.dart';

import '../../../navigators/app_navigator.dart';
import '../../../navigators/route_names.dart';

class SplashController {

  SplashController();

  Future<void> waitAndNavigate() async {
    // await _filePickerService.deleteAllCache();
    await 1.seconds.wait;

    AppNavigator.navigatorKey.currentState?.pushNamedAndRemoveUntil(
      RouteNames.signInScreen,
          (route) => false,
    );
  }
}
