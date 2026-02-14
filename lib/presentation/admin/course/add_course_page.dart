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

class AddCoursePage extends StatelessWidget {
  final formKey=GlobalKey<FormState>();
  CourseFirebase courseFirebase=CourseFirebase();
  @override
  Widget build(BuildContext context) {
    final appCubit=BlocProvider.of<AppCubit>(context);
    final courseCubit=BlocProvider.of<CourseCubit>(context);
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: GlobalRichText(text: AppString.addNewCourse),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(
            vertical: SizeManager.size18,
            horizontal: SizeManager.size14,
          ),
          child: SingleChildScrollView(
            child: BlocConsumer<CourseCubit, CourseState>(
              listener: (context, state) {
                if(state is AddCourseFailure){
                  showSnackBar(context, state.message);
                }
                if (state is AddCourseSuccess) {
                  showSnackBar(context, state.message);
                  Navigator.pop(context);
                }
              },
              builder: (context, state) {
                if(state is AddCourseLoading){
                  return const LoadingProgress();
                }
                return Form(
                  key: formKey,
                  child: Column(
                    children: [
                      SizedBox(
                        height: 20.w,
                      ),
                      CustomTextFormField(
                        text: AppString.nameKey,
                        controller:
                            courseFirebase.courseName,
                      ),
                      CustomTextFormField(
                        text: AppString.students,
                        controller:
                        courseFirebase.students,
                        keyboardType: TextInputType.number,
                        regexCondition: RegexManager.countRegex,
                      ),
                      CustomTextFormField(
                        text: AppString.sessions,
                        controller:
                        courseFirebase.sessions,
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
                            value: appCubit.paid,
                            onChanged: (value) {
                              appCubit
                                  .changePaidState(value);
                            },
                          ),
                        ],
                      ),
                      Visibility(
                        visible: appCubit.paid,
                        child: CustomTextFormField(
                          text: AppString.priceKey,
                          controller: courseFirebase.price,
                          keyboardType: TextInputType.number,
                          regexCondition: RegexManager.priceRegex,
                        ),
                      ),
                      SizedBox(
                        height: 1.w,
                      ),
                      CustomButton(fontSize: SizeManager.size14,
                        text: AppString.add,
                        onTap: () async {
                          if(formKey.currentState!.validate()){
                            await courseCubit
                                .addCourse(
                              courseModel: courseFirebase
                                  .courseData(appCubit.paid),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
