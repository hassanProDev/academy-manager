import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/color_manager.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/globale_text.dart';
import 'package:academy_manager/data/models/course_model.dart';
import 'package:academy_manager/presentation/admin/course/widgets/custom_dialog_button.dart';
import 'package:academy_manager/presentation/admin/course/widgets/delete_course_dialog.dart';
import 'package:academy_manager/presentation/admin/course/widgets/update_course_dialog.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class CustomCourseDialog extends StatelessWidget {
  final CourseModel courseModel;

  const CustomCourseDialog({super.key, required this.courseModel});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: ColorManager.grayOpacityColor,
      elevation: 0,
      contentTextStyle: TextStyle(
        color: ColorManager.blackColor,
        fontSize: SizeManager.size14,
        fontWeight: FontWeight.w500,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(32.0),
      ),
      title: Center(
          child: GlobalText(
        text: courseModel.name!,
        fontWeight: FontWeight.bold,
        fontSize: SizeManager.size18,
        color: ColorManager.primaryColor,
      )),
      content: Container(
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(15)),
        padding: EdgeInsets.all(10.sp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            GlobalText(
              text: AppString.sessions +
                  ": " +
                  (courseModel.sessionsCount.toString()),
              color: ColorManager.primaryColor,
              fontSize: SizeManager.size16,
            ),
            GlobalText(
              text: AppString.students +
                  ": " +
                  (courseModel.studentCount.toString()),
              color: ColorManager.primaryColor,
              fontSize: SizeManager.size16,
            ),
            GlobalText(
              text: AppString.priceKey + ": " + (courseModel.price.toString()),
              color: ColorManager.primaryColor,
              fontSize: SizeManager.size16,
            ),
            SizedBox(
              height: 18,
            ),
            GlobalText(
              text: AppString.signature +
                  ": " +
                  (courseModel.signatureName.toString()),
              color: ColorManager.primaryColor,
              fontSize: SizeManager.size16,
            ),
            GlobalText(
              text: courseModel.registrationDate.toString(),
              fontWeight: FontWeight.bold,fontSize: SizeManager.size14,
            ),
          ],
        ),
      ),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            CustomDialogButton(

              text: AppString.update,
              color: ColorManager.primaryColor,
              textColor: Colors.white,

              onPressed: () {
                Navigator.pop(context);
                showDialog(
                    context: context,
                    builder: (context) =>
                        UpdateCourseDialog(courseModel: courseModel));
              },
            ),
            CustomDialogButton(
              text: AppString.delete,
              color: Colors.red,
              textColor: Colors.white,
              onPressed: () {
                Navigator.pop(context);

                showDialog(
                    context: context,
                    builder: (context) =>
                        DeleteCourseDialog(courseModel: courseModel));
              },
            ),
            CustomDialogButton(
              text: AppString.ok,
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ],
    );
  }
}
