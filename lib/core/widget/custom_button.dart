import 'package:academy_manager/core/color_manager.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/globale_text.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final double? width;
  final double? height;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final Color? textColor;
  void Function()? onTap;

  CustomButton({
    super.key,
    required this.text,
    this.onTap,
    this.height,
    this.textColor,
    this.color,
    this.width,
    this.fontWeight,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width ?? 50.w,
        height: height ?? 10.w,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          color: color ?? ColorManager.primaryColor,
        ),
        child: GlobalText(
          text: text,
          color: textColor ?? ColorManager.whiteColor,
          fontSize: fontSize ?? SizeManager.size16,
          fontWeight: fontWeight,
        ),
      ),
    );
  }
}
