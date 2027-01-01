import 'package:flutter/material.dart';

class ResponsiveHelper {
  //Responsive_Size
  static MediaQueryData of(BuildContext context) {
    return MediaQuery.of(context);
  }

  static double screenWidth(BuildContext context) {
    return of(context).size.width;
  }

  static double screenHeight(BuildContext context) {
    return of(context).size.height;
  }

  static bool isMobile(BuildContext context) {
    return screenWidth(context) < 600;
  }


  static bool isTablet(BuildContext context) {
    final width = screenWidth(context);
    return width >= 600 && width < 1024;
  }

  static bool isDesktop(BuildContext context) {
    return screenWidth(context) >= 1024;
  }

  //Responsive-Value
  static double responsiveValue(
    BuildContext context, {
    required double mobile,
    required double tablet,
    required double desktop,
  }) {
    if (isMobile(context)) {
      return mobile;
    } else if (isTablet(context)) {
      return tablet;
    } else {
      return desktop;
    }
  }

  //Responsive-Spacing
  static double responsiveSpacing(
    BuildContext context, {
    required double mobile,
    required double tablet,
    required double desktop,
  }) {
    return responsiveValue(
      context,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
    );
  }

  //Responsive-FontSize
  static double responsiveFontSize(
    BuildContext context, {
    required double mobile,
    required double tablet,
    required double desktop,
  }) {
    return responsiveValue(
      context,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
    );
  }

  //Responsive-Padding
  static EdgeInsets responsivePadding(
    BuildContext context, {
    required double mobile,
    required double tablet,
    required double desktop,
  }) {
    return EdgeInsets.all(
      responsiveValue(
        context,
        mobile: mobile,
        tablet: tablet,
        desktop: desktop,
      ),
    );
  }

  //Responsive-Margin
  static EdgeInsets responsiveMargin(
    BuildContext context, {
    required double mobile,
    required double tablet,
    required double desktop,
  }) {
    return EdgeInsets.all(
      responsiveValue(
        context,
        mobile: mobile,
        tablet: tablet,
        desktop: desktop,
      ),
    );
  }
}
