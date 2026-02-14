import 'package:academy_manager/core/color_manager.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class CustomDialogButton extends StatelessWidget {
  void Function()? onPressed;
  String text;
  Color? color;
  Color? textColor;

  CustomDialogButton({
    super.key,
    this.onPressed,
    required this.text,
    this.color,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 22.w,
      height: 8.w,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor:color?? ColorManager.whiteColor,
          textStyle:  TextStyle(
            fontSize: SizeManager.size16,
            color: ColorManager.blueColor,
          ),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          // shadowColor: Colors.lightBlue,
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(color:textColor?? ColorManager.primaryColor),
        ),
      ),
    );
  }
}
