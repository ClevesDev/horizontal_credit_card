import 'package:flutter/widgets.dart';

/// Internal color tokens used across the package so `lib/` relies exclusively
/// on `package:flutter/widgets.dart` with zero Material library imports.
abstract final class CardColors {
  /// Fully transparent color (`0x00000000`).
  static const Color transparent = Color(0x00000000);

  /// Pure opaque black (`0xFF000000`).
  static const Color black = Color(0xFF000000);

  /// Pure opaque white (`0xFFFFFFFF`).
  static const Color white = Color(0xFFFFFFFF);
}

/// Internal Material Icons code points kept as pure `IconData` constants so
/// widgets render identically and `find.byIcon(Icons.*)` continues to match
/// without importing `package:flutter/material.dart`.
abstract final class CardIcons {
  /// Standard lock icon (`Icons.lock`).
  static const IconData lock = IconData(0xe3ae, fontFamily: 'MaterialIcons');

  /// Standard credit card icon (`Icons.credit_card`).
  static const IconData creditCard =
      IconData(0xe19f, fontFamily: 'MaterialIcons');

  /// Rounded copy icon (`Icons.copy_rounded`).
  static const IconData copyRounded =
      IconData(0xf66c, fontFamily: 'MaterialIcons');

  /// Rounded check icon (`Icons.check_rounded`).
  static const IconData checkRounded =
      IconData(0xf636, fontFamily: 'MaterialIcons');
}
