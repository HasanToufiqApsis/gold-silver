import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controllers/splash_controller.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({
    Key? key,
  }) : super(key: key);

  @override
  ConsumerState createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  late final SplashController _splashController;

  @override
  void initState() {
    _splashController = SplashController(

    );

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      _splashController.waitAndNavigate();
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Hero(
          tag: 'logo',
          //const Text(String.fromEnvironment('base_url'), style: TextStyle(color: Colors.white, fontSize: 16),),
          child: FlutterLogo(
            size: MediaQuery.of(context).size.width / 2.5,
          ),
        ),
      ),
    );
  }
}
