import 'dart:convert';

import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/assets_manager.dart';
import 'package:academy_manager/core/color_manager.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/card_container.dart';
import 'package:academy_manager/core/widget/globale_text.dart';
import 'package:academy_manager/data/models/task_model.dart';
import 'package:flutter/material.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';
import 'package:sizer/sizer.dart';

class TaskCard extends StatelessWidget {
  TaskModel taskModel;

  TaskCard({super.key, required this.taskModel});

  @override
  Widget build(BuildContext context) {
    return CardContainer(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        GlobalText(
          text: "${taskModel.taskNumber}",
          fontSize: SizeManager.size16,
          color: ColorManager.blackColor,
          fontWeight: FontWeight.bold,
        ),
        SizedBox(height: 8),
        GlobalText(
          text:
              "${taskModel.startDate!.year}-${taskModel.startDate!.month}-${taskModel.startDate!.day}",
          fontSize: SizeManager.size16,
          color: ColorManager.blackColor,
          fontWeight: FontWeight.bold,
        ),
        SizedBox(height: 8),
        GlobalText(
          text:
              "${TimeOfDay(hour: taskModel.startDate!.hour, minute: taskModel.startDate!.minute).format(context)}",
          fontSize: SizeManager.size16,
          color: ColorManager.blackColor,
          fontWeight: FontWeight.bold,
        ),
        SizedBox(height: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GlobalText(
              text: "${AppString.task}: ${taskModel.name}.",
              fontSize: SizeManager.size16,
              color: ColorManager.blackColor,
              fontWeight: FontWeight.bold,
            ),
            SizedBox(height: 8),
            GlobalText(
              text: " ${taskModel.task}",
              fontSize: SizeManager.size14,
              color: Colors.grey[700],
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
        SizedBox(height: 16.0),
        Divider(color: Colors.grey[400], thickness: 1.0),
        SizedBox(height: 16.0),
        PrettyQr(
          data: jsonEncode({
            AppString.idKey: taskModel.id!,
            AppString.type: AppString.task,
          }),
          size: 20.w,
          // image: AssetImage(AssetsManager.logo),
        ),
      ],
    );
  }
}
