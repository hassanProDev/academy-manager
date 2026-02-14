import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/color_manager.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/global_rich_text.dart';
import 'package:academy_manager/core/widget/globale_text.dart';
import 'package:flutter/material.dart';

class SettingPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: GlobalRichText(text: AppString.setting),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: SizeManager.size18,
          horizontal: SizeManager.size14,
        ),
        child: ListView(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height*0.7,
              alignment: Alignment.center,
              child: GlobalText(
                text: AppString.comingSoon,
                fontSize: SizeManager.size24,
                color: ColorManager.blackColor,
                fontWeight: FontWeight.bold,
              ),
            ),

          ],
        ),
      ),
    );
  }
}
