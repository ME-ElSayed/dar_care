import 'package:flutter/material.dart';

import '../tokens/custom_colors.dart';
import 'theme_data_factory.dart';

abstract final class LightTheme {
  static ThemeData get theme => createDarCareTheme(
    brightness: Brightness.light,
    colors: CustomColors.light,
  );
}
