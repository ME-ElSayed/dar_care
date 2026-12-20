import 'package:flutter/material.dart';

@immutable
final class CustomColors extends ThemeExtension<CustomColors> {
  const CustomColors({
    required this.paper,
    required this.canvas,
    required this.ink,
    required this.brand,
    required this.green,
    required this.muted,
    required this.inputBorder,
    required this.danger,
    required this.warningInk,
    required this.skeletonBase,
    required this.skeletonHighlight,
    required this.skyTop,
    required this.skyBottom,
    required this.houseBack,
    required this.houseFront,
    required this.door,
    required this.amber,
    Color? blue,
    Color? line,
  }) : blue = blue ?? skeletonHighlight,
       line = line ?? inputBorder;

  static const light = CustomColors(
    paper: Color(0xFFFFFFFF),
    canvas: Color(0xFFEAF3FA),
    ink: Color(0xFF142F4B),
    brand: Color(0xFF135384),
    green: Color(0xFF145944),
    muted: Color(0xFF3E5C76),
    inputBorder: Color(0xFF65819C),
    danger: Color(0xFF8F2F35),
    warningInk: Color(0xFF704719),
    skeletonBase: Color(0xFFEAF3FA),
    skeletonHighlight: Color(0xFFD6E9F8),
    skyTop: Color(0xFF91C7EC),
    skyBottom: Color(0xFFD6E9F8),
    houseBack: Color(0xFFDFEDF8),
    houseFront: Color(0xFFD3E6F5),
    door: Color(0xFFF3FBFF),
    amber: Color(0xFFF3C98B),
    blue: Color(0xFFD6E9F8),
    line: Color(0xFFD3E4F1),
  );

  static const dark = CustomColors(
    paper: Color(0xFF19334F),
    canvas: Color(0xFF0F2136),
    ink: Color(0xFFEEF6FC),
    brand: Color(0xFF8CC8F2),
    green: Color(0xFF9CE2C7),
    muted: Color(0xFFADC6DB),
    inputBorder: Color(0xFF7696B6),
    danger: Color(0xFFFFB4B4),
    warningInk: Color(0xFFF6D09A),
    skeletonBase: Color(0xFF0F2136),
    skeletonHighlight: Color(0xFF1F4469),
    skyTop: Color(0xFF0A1728),
    skyBottom: Color(0xFF22527C),
    houseBack: Color(0xFF152C45),
    houseFront: Color(0xFF1D3C5A),
    door: Color(0xFFCFE6F7),
    amber: Color(0xFFF3C98B),
    blue: Color(0xFF1F4469),
    line: Color(0xFF2F4E6D),
  );

  final Color paper;
  final Color canvas;
  final Color ink;
  final Color brand;
  final Color green;
  final Color muted;
  final Color inputBorder;
  final Color danger;
  final Color warningInk;
  final Color skeletonBase;
  final Color skeletonHighlight;
  final Color skyTop;
  final Color skyBottom;
  final Color houseBack;
  final Color houseFront;
  final Color door;
  final Color amber;
  final Color blue;
  final Color line;

  @override
  CustomColors copyWith({
    Color? paper,
    Color? canvas,
    Color? ink,
    Color? brand,
    Color? green,
    Color? muted,
    Color? inputBorder,
    Color? danger,
    Color? warningInk,
    Color? skeletonBase,
    Color? skeletonHighlight,
    Color? skyTop,
    Color? skyBottom,
    Color? houseBack,
    Color? houseFront,
    Color? door,
    Color? amber,
    Color? blue,
    Color? line,
  }) {
    return CustomColors(
      paper: paper ?? this.paper,
      canvas: canvas ?? this.canvas,
      ink: ink ?? this.ink,
      brand: brand ?? this.brand,
      green: green ?? this.green,
      muted: muted ?? this.muted,
      inputBorder: inputBorder ?? this.inputBorder,
      danger: danger ?? this.danger,
      warningInk: warningInk ?? this.warningInk,
      skeletonBase: skeletonBase ?? this.skeletonBase,
      skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
      skyTop: skyTop ?? this.skyTop,
      skyBottom: skyBottom ?? this.skyBottom,
      houseBack: houseBack ?? this.houseBack,
      houseFront: houseFront ?? this.houseFront,
      door: door ?? this.door,
      amber: amber ?? this.amber,
      blue: blue ?? this.blue,
      line: line ?? this.line,
    );
  }

  @override
  CustomColors lerp(covariant CustomColors? other, double t) {
    if (other == null) return this;
    return CustomColors(
      paper: Color.lerp(paper, other.paper, t)!,
      canvas: Color.lerp(canvas, other.canvas, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      brand: Color.lerp(brand, other.brand, t)!,
      green: Color.lerp(green, other.green, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      inputBorder: Color.lerp(inputBorder, other.inputBorder, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      warningInk: Color.lerp(warningInk, other.warningInk, t)!,
      skeletonBase: Color.lerp(skeletonBase, other.skeletonBase, t)!,
      skeletonHighlight: Color.lerp(
        skeletonHighlight,
        other.skeletonHighlight,
        t,
      )!,
      skyTop: Color.lerp(skyTop, other.skyTop, t)!,
      skyBottom: Color.lerp(skyBottom, other.skyBottom, t)!,
      houseBack: Color.lerp(houseBack, other.houseBack, t)!,
      houseFront: Color.lerp(houseFront, other.houseFront, t)!,
      door: Color.lerp(door, other.door, t)!,
      amber: Color.lerp(amber, other.amber, t)!,
      blue: Color.lerp(blue, other.blue, t)!,
      line: Color.lerp(line, other.line, t)!,
    );
  }
}
