import 'package:flutter/cupertino.dart';

class AppDimens{
  AppDimens._();

  ///padding
  static const primaryPadding = 16.0;
  static const padding2 = 2.0;
  static const padding4 = 4.0;
  static const padding6 = 6.0;
  static const padding8 = 8.0;
  static const padding10 = 10.0;
  static const padding12 = 12.0;
  static const padding14 = 14.0;
  static const padding16 = 16.0;
  static const padding18 = 18.0;
  static const padding24 = 24.0;
  static const padding32 = 32.0;
  static const padding36 = 36.0;
  static const padding64 = 64.0;

//static const homeTabBarSafePadding = icon+padding4+(padding12*2)+padding24+text+main padding from tabBar;
  static const homeTabBarSafePadding = 24.0+padding4+(padding12*2)+padding24+16+padding24;

  ///radius
  static const primaryRadius = 8.0;
  static const radius16 = 16.0;
  static const radius8 = 8.0;
  static const radius6 = 6.0;
  static const radius4 = 4.0;

  ///ui sizes
  static const gridViewChildAspectRatio = 1.3;

  static displayWidth({required BuildContext context}) =>
      MediaQuery.of(context).size.width;
}