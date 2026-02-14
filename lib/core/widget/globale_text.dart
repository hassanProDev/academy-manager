import 'package:academy_manager/core/color_manager.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:flutter/material.dart';

class GlobalText extends StatelessWidget {
  String text;
  Color? color;
  double? fontSize;
  FontWeight? fontWeight;

  GlobalText({
    super.key,
    required this.text,
    this.color,
    this.fontSize,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: color ?? ColorManager.orangeColor,
        fontSize: fontSize ?? SizeManager.size14,
        fontWeight: fontWeight ?? FontWeight.normal,
      ),
    );
  }
}
