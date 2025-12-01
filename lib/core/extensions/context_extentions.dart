import 'package:flutter/material.dart';

extension ContextExtensions on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;

  Orientation get orientation => MediaQuery.orientationOf(this);
  bool get isPortrait => orientation == Orientation.portrait;

  bool get isMobile => screenWidth < 600;
  bool get isTablet => screenWidth >= 600 && screenWidth < 1024;
  bool get isDesktop => screenWidth >= 1024;

  double get spacingXS => screenWidth * 0.01;
  double get spacingS => screenWidth * 0.025;
  double get spacingM => screenWidth * 0.05;
  double get spacingL => screenWidth * 0.075;
  double get spacingXL => screenWidth * 0.1;

  double get buttonHeight => screenHeight * 0.07;
  double get inputFieldHeight => screenHeight * 0.065;
  double get avatarSize => screenWidth * 0.15;
  double get cardHeight => screenHeight * 0.25;

  EdgeInsets get padAllS => EdgeInsets.all(spacingS);
  EdgeInsets get padAllM => EdgeInsets.all(spacingM);
  EdgeInsets get padAllL => EdgeInsets.all(spacingL);

  EdgeInsets get marginAllS => EdgeInsets.all(spacingS);
  EdgeInsets get marginAllM => EdgeInsets.all(spacingM);
  EdgeInsets get marginAllL => EdgeInsets.all(spacingL);

  EdgeInsets get padHorizontalM => EdgeInsets.symmetric(horizontal: spacingM);
  EdgeInsets get padVerticalM => EdgeInsets.symmetric(vertical: spacingM);

  SizedBox get gapS => SizedBox(height: spacingS);
  SizedBox get gapM => SizedBox(height: spacingM);
  SizedBox get gapL => SizedBox(height: spacingL);

  BorderRadius get borderRadiusS => BorderRadius.circular(spacingS);
  BorderRadius get borderRadiusM => BorderRadius.circular(spacingM);

  double scaledFont(double baseSize) => baseSize * screenWidth / 375;
}
