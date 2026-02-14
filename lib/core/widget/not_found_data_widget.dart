import 'package:academy_manager/core/assets_manager.dart';
import 'package:academy_manager/core/color_manager.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/globale_text.dart';
import 'package:flutter/material.dart';

class NotFoundDataWidget extends StatelessWidget {
  final String message;
  const NotFoundDataWidget({super.key,this.message=""});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GlobalText(
            text: message,
            fontSize: SizeManager.size16,
            color: ColorManager.blackColor,
            fontWeight: FontWeight.bold,
          ),
          Image.asset(AssetsManager.logo),
        ],
      ),
    );
  }
}
