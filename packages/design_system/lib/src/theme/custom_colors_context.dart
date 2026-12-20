import 'package:flutter/material.dart';

import '../tokens/custom_colors.dart';

extension CustomColorsBuildContext on BuildContext {
  CustomColors get customColors {
    final colors = Theme.of(this).extension<CustomColors>();
    assert(colors != null, 'The active theme must register CustomColors.');
    return colors!;
  }
}
