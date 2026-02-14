import 'package:academy_manager/core/color_manager.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:flutter/material.dart';

class GlobalRichText extends StatelessWidget {
  String text;
  double? fontSize;
  GlobalRichText({
    super.key,
    required this.text,
    this.fontSize,
  });

  List<InlineSpan> listSpan = [];
  int counter = 0;

  @override
  Widget build(BuildContext context) {

    // for (int i = 0; i < text.length; i++) {
    //   runCounter(i);
    //   addBlueSpan(counter, i);
    //   addOrangeSpan(counter, i);
    //   counter = 0;
    // }

    return RichText(
      text: TextSpan(text: text,style: TextStyle(
        fontSize:fontSize?? SizeManager.size22,
        fontWeight: FontWeight.bold,
        color: ColorManager.primaryColor,
      ),),
    );
  }

  void addOrangeSpan(int counter, int index) {
    if (counter > 2) {
      listSpan.add(
        TextSpan(
          text: text[index],
          style: TextStyle(
            fontSize:fontSize?? SizeManager.size22,
            fontWeight: FontWeight.bold,
            color: ColorManager.orangeColor,
            fontFamily: 'Poppins'
          ),
        ),
      );
    }
    return;
  }

  void addBlueSpan(int counter, int index) {
    if (counter < 3) {
      listSpan.add(
        TextSpan(
          text: text[index],
          style: TextStyle(
            fontSize:fontSize?? SizeManager.size22,
            fontWeight: FontWeight.bold,
            color: ColorManager.primaryColor,
          ),
        ),
      );
    }
    return;
  }

  void runCounter(int i) {
    for (int elementCount = 1; elementCount <= i; elementCount++) {
      if (i % elementCount == 0) {
        counter++;
      }
    }
    return;
  }
}
