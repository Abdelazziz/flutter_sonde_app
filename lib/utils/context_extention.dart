import 'package:flutter/material.dart';

extension MediaQuerySizeExtension on BuildContext {
  double get heightDevice => MediaQuery.of(this).size.height;
  double get widthDevice => MediaQuery.of(this).size.width;

  ThemeData get theme => Theme.of(this);
}
