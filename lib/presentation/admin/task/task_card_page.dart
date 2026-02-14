import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/business_logic/cubit/task/task_cubit.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/assets_manager.dart';
import 'package:academy_manager/core/color_manager.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/custom_button.dart';
import 'package:academy_manager/core/widget/global_rich_text.dart';
import 'package:academy_manager/core/widget/globale_text.dart';
import 'package:academy_manager/core/widget/task_card.dart';
import 'package:academy_manager/utils/helper_methods.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';
import 'package:screenshot/screenshot.dart';
import 'package:sizer/sizer.dart';

class TaskCardPage extends StatelessWidget {
  ScreenshotController taskCard = ScreenshotController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: GlobalRichText(text: AppString.taskCard),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: SizeManager.size14,
                    vertical: SizeManager.size18),
                child: Screenshot(
                  controller: taskCard,
                  child: TaskCard(
                      taskModel: BlocProvider.of<AppCubit>(context).taskModel!),
                ),
              ),
              SizedBox(height: 16.0),
              CustomButton(
                text: AppString.share,
                onTap: () {
                  shareCard(taskCard);
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
