import 'package:flutter/material.dart';

import '../../core/constants.dart';

class Responsive {
  static bool isTablet(BuildContext context) {
    return MediaQuery.of(context).size.width >= Constants.tabletBreakpoint;
  }

  static int getGridCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= 1200) {
      return 4;
    } else if (width >= 800) {
      return 3;
    } else {
      return 2;
    }
  }

  static double getScreenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  static double getScreenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  static double getPadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= 1200) {
      return 24.0;
    } else if (width >= 800) {
      return 20.0;
    } else {
      return 16.0;
    }
  }

  static double getTextScale(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= 1200) {
      return 1.2;
    } else if (width >= 800) {
      return 1.1;
    } else {
      return 1.0;
    }
  }
}
