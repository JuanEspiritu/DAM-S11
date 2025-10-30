import 'package:flutter/material.dart';
import 'theme_extension.dart';

final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  primarySwatch: Colors.blue,
  extensions: <ThemeExtension<dynamic>>[
    CustomColors.light,
  ],
);

final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  primarySwatch: Colors.blue,
  extensions: <ThemeExtension<dynamic>>[
    CustomColors.dark,
  ],
);
