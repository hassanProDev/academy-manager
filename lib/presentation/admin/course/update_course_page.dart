import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/business_logic/cubit/course/course_cubit.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/color_manager.dart';
import 'package:academy_manager/core/regex_manager.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/custom_button.dart';
import 'package:academy_manager/core/widget/custom_textformfield.dart';
import 'package:academy_manager/core/widget/global_rich_text.dart';
import 'package:academy_manager/core/widget/globale_text.dart';
import 'package:academy_manager/core/widget/loading_progress.dart';
import 'package:academy_manager/data/remote/course_firebase.dart';
import 'package:academy_manager/utils/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

class UpdateCoursePage extends StatelessWidget {
  CourseFirebase courseFirebase = CourseFirebase();

  @override
  Widget build(BuildContext context) {
    final courseCubit = BlocProvider.of<CourseCubit>(context);
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: GlobalRichText(
              text:
                  "${AppString.update} ${BlocProvider.of<AppCubit>(context).courseModel!.name} ${AppString.course}"),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(
            vertical: SizeManager.size18,
            horizontal: SizeManager.size14,
          ),
          child: SingleChildScrollView(
            child: BlocConsumer<CourseCubit, CourseState>(
              listener: (context, state) {
                if (state is UpdateCourseFailure) {
                  showSnackBar(context, state.message);
                }
                if (state is UpdateCourseSuccess) {
                  showSnackBar(context, state.message);
                  Navigator.pop(context);
                }
              },
              builder: (context, state) {
                if (state is UpdateCourseLoading) {
                  return const LoadingProgress();
                }
                return Column(
                  children: [
                    SizedBox(
                      height: 20.w,
                    ),
                    CustomTextFormField(
                      text: AppString.nameKey,
                      controller: courseFirebase.courseName,
                      regexCondition: RegexManager.stringRegex,
                    ),
                    CustomTextFormField(
                      text: AppString.students,
                      controller: courseFirebase.students,
                      regexCondition: RegexManager.countRegex,
                      keyboardType: TextInputType.number,
                    ),
                    CustomTextFormField(
                      text: AppString.sessions,
                      controller: courseFirebase.sessions,
                      keyboardType: TextInputType.number,
                      regexCondition: RegexManager.countRegex,
                    ),
                    Row(
                      children: [
                        GlobalText(
                          text: AppString.paid,
                          color: ColorManager.primaryColor,
                          fontSize: SizeManager.size16,
                        ),
                        Switch(
                          value: BlocProvider.of<AppCubit>(context).paid,
                          onChanged: (value) {
                            BlocProvider.of<AppCubit>(context)
                                .changePaidState(value);
                          },
                        ),
                      ],
                    ),
                    Visibility(
                      visible: BlocProvider.of<AppCubit>(context).paid,
                      child: CustomTextFormField(
                        text: AppString.priceKey,
                        keyboardType: TextInputType.number,
                        controller: courseFirebase.price,
                        regexCondition: RegexManager.priceRegex,
                      ),
                    ),
                    SizedBox(
                      height: 1.w,
                    ),
                    CustomButton(
                      text: AppString.update,
                      onTap: () async {
                        await courseCubit.updateCourse(
                          courseModel: courseFirebase.updateCourseData(
                              BlocProvider.of<AppCubit>(context).courseModel!),
                        );
                      },
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
