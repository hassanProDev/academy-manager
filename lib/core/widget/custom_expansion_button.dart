import 'package:academy_manager/core/color_manager.dart';
import 'package:academy_manager/core/widget/globale_text.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class CustomExpansionButton extends StatelessWidget {
  Color? textColor;
  Color? color;
  String text;
  void Function()? onTap;

  CustomExpansionButton({
    super.key,
    this.color,
    this.textColor,
    required this.text,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 12.sp,
          vertical: 5.sp,
        ),
        decoration: BoxDecoration(
          color: color ?? ColorManager.blueColor,
          borderRadius: BorderRadius.circular(35),
        ),
        child: GlobalText(
          text: text,
          color: textColor ?? ColorManager.whiteColor,
        ),
      ),
    );
  }
}
