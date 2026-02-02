import 'package:flutter/material.dart';

double getResponsiveFontSize(BuildContext context, {required double fontSize}) {
  double scaleFactor = getScaleFactor(context);
  double responsiveFontSize = fontSize * scaleFactor;
  double lowerLimit = fontSize * 0.8;
  double higherLimit = fontSize * 1.25;
  responsiveFontSize = responsiveFontSize.clamp(lowerLimit, higherLimit);
  return responsiveFontSize;
}

double getScaleFactor(BuildContext context) {
  double width = MediaQuery.sizeOf(context).width;
  if (width < 550) {
    return (width / 400);
  } else if (width > 550 && width < 1000) {
    return (width / 750);
  } else {
    return (width / 1200);
  }
}
