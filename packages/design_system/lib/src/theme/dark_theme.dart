import 'package:flutter/material.dart';

import '../tokens/custom_colors.dart';
import 'theme_data_factory.dart';

abstract final class DarkTheme {
  static ThemeData get theme => createDarCareTheme(
    brightness: Brightness.dark,
    colors: CustomColors.dark,
  );
}
