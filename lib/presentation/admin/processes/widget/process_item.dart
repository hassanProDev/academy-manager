import 'package:academy_manager/core/color_manager.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/globale_text.dart';
import 'package:academy_manager/data/models/process_model.dart';
import 'package:flutter/material.dart';

class ProcessItem extends StatelessWidget {
  ProcessModel processModel;

  ProcessItem({super.key, required this.processModel});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        processModel.onTap==null?(){

        }:processModel.onTap!(context);
      },
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(18),
              decoration: BoxDecoration(
                  color: ColorManager.grayOpacityColor,
                  borderRadius: BorderRadius.circular(35)),
              child: Icon(
                processModel.icon,
                size: 50,
                color: ColorManager.primaryColor,
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            GlobalText(
              text: processModel.title,
              fontSize: SizeManager.size16,
              color: ColorManager.blueColor,
              fontWeight: FontWeight.bold,
            ),
            GlobalText(
              text: processModel.description,
              fontSize: SizeManager.size14,
              color: ColorManager.blueColor,
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
      ),
    );
  }
}
