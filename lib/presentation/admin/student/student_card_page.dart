import 'dart:convert';

import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/business_logic/cubit/student/student_cubit.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/assets_manager.dart';
import 'package:academy_manager/core/color_manager.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/custom_button.dart';
import 'package:academy_manager/core/widget/global_rich_text.dart';
import 'package:academy_manager/core/widget/globale_text.dart';
import 'package:academy_manager/utils/helper_methods.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';
import 'package:screenshot/screenshot.dart';
import 'package:sizer/sizer.dart';

class StudentCardPage extends StatelessWidget {
  final previewContainer = ScreenshotController();

  @override
  Widget build(BuildContext context) {
    final appCubit = BlocProvider.of<AppCubit>(context);
    final studentCubit = BlocProvider.of<StudentCubit>(context);
    return Scaffold(
      appBar: AppBar(
        title: GlobalRichText(
            text:
                "${appCubit.groupModel!.name} ${appCubit.groupModel!.startTime}"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Screenshot(
            controller: previewContainer,
            child: Material(
              child: Column(
                children: [
                  SizedBox(
                    height: 4.w,
                  ),
                  GlobalText(
                    text: "${appCubit.groupModel!.name}".toUpperCase(),
                    fontSize: SizeManager.size22,
                    color: ColorManager.blackColor,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(
                    height: SizeManager.size4,
                  ),
                  GlobalText(
                    text: "${appCubit.studentModel!.days}",
                    fontSize: SizeManager.size16,
                    color: ColorManager.blackColor,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(
                    height: SizeManager.size4,
                  ),
                  GlobalText(
                    text: "${appCubit.groupModel!.startTime}",
                    fontSize: SizeManager.size16,
                    color: ColorManager.orangeColor,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(
                    height: SizeManager.size14,
                  ),
                  Center(
                    child: PrettyQr(
                      data: jsonEncode({AppString.idKey:appCubit.studentModel!.id!,AppString.type:AppString.student}),
                      size: 55.w,
                      typeNumber: 4,
                      // image: const AssetImage(AssetsManager.logo),
                    ),
                  ),
                  SizedBox(
                    height: SizeManager.size14,
                  ),
                  GlobalText(
                    text:
                        "${AppString.nameKey}: ${appCubit.studentModel!.firstName} ${appCubit.studentModel!.secondName} ${appCubit.studentModel!.thirdName}",
                    fontSize: SizeManager.size14,
                    color: ColorManager.blackColor,
                    fontWeight: FontWeight.bold,
                  ),
                  GlobalText(
                    text:
                        "${AppString.idKey}: ${appCubit.studentModel!.nationalId}",
                    fontSize: SizeManager.size14,
                    color: ColorManager.blackColor,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(
                    height: 4.w,
                  )
                ],
              ),
            ),
          ),
          SizedBox(
            height: SizeManager.size14,
          ),
          CustomButton(
            text: AppString.share,
            onTap: () async {
              await shareCard(previewContainer);
            },
          ),
        ],
      ),
    );
  }
}
