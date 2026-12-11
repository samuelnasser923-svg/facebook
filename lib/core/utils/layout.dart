import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// The Figma design leaves 43 px below the Meta logo. Keep that exact spacing
/// on devices without a home indicator while still clearing taller insets.
double designBottomPadding(BuildContext context) {
  final double systemInset = MediaQuery.viewPaddingOf(context).bottom;
  return math.max(43, systemInset + 9);
}
