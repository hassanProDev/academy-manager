import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/business_logic/cubit/student/student_cubit.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/errors_message.dart';
import 'package:academy_manager/core/regex_manager.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/custom_button.dart';
import 'package:academy_manager/core/widget/custom_textformfield.dart';
import 'package:academy_manager/core/widget/global_rich_text.dart';
import 'package:academy_manager/core/widget/loading_progress.dart';
import 'package:academy_manager/data/remote/student_firebase.dart';
import 'package:academy_manager/utils/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UpdateStudentPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final studentCubit = BlocProvider.of<StudentCubit>(context);
    final appCubit = BlocProvider.of<AppCubit>(context);
    StudentFirebase studentFirebase = StudentFirebase();
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        title: GlobalRichText(
          text: AppString.updateStudent,
        ),
      ),
      body: SingleChildScrollView(
        child: BlocListener<StudentCubit, StudentState>(
          listener: (context, state) {
            if (state is UpdateStudentFailure) {
              showSnackBar(context, state.message);
            }
            if (state is UpdateStudentSuccess) {
              showSnackBar(context, state.message);
              Navigator.pop(context);
            }
          },
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: SizeManager.size18,
              horizontal: SizeManager.size14,
            ),
            child: BlocBuilder<StudentCubit, StudentState>(
              builder: (context, state) {
                if (state is UpdateStudentLoading) {
                  return const LoadingProgress();
                }
                return Column(
                  children: [
                    CustomTextFormField(
                      text: AppString.firstName,
                      regexCondition: RegexManager.stringRegex,
                      controller: studentFirebase.firstName,
                    ),
                    CustomTextFormField(
                      text: AppString.secondName,
                      regexCondition: RegexManager.stringRegex,
                      controller: studentFirebase.secondName,
                    ),
                    CustomTextFormField(
                      text: AppString.thirdName,
                      regexCondition: RegexManager.stringRegex,
                      controller: studentFirebase.thirdName,
                    ),
                    CustomTextFormField(
                      text: AppString.phone,
                      keyboardType: TextInputType.number,
                      regexCondition: RegexManager.phoneRegex,
                      controller: studentFirebase.phone,
                    ),
                    CustomTextFormField(
                      text: AppString.nationalId,
                      regexCondition: RegexManager.nationalIdRegex,
                      controller: studentFirebase.nationalId,
                      keyboardType: TextInputType.number,
                    ),
                    Visibility(
                      visible: appCubit.studentModel!.price!=0,
                      child: CustomTextFormField(
                        text: AppString.paid,
                        regexCondition: RegexManager.priceRegex,
                        controller:studentFirebase.paid,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                    CustomButton(
                      text: AppString.updateStudent,
                      onTap: () {
                        if (studentFirebase.paid.text != "") {
                          if (double.parse(studentFirebase.paid.text) < 0) {
                            showSnackBar(context, ErrorMessage.invalidPrice);
                          }
                          if (double.parse(studentFirebase.paid.text) >
                              appCubit.courseModel!.price) {
                            showSnackBar(context,
                                "${ErrorMessage.invalidPriceYouNeedPayMaximum} ${appCubit.courseModel!.price} ${AppString.pound}");
                          }
                          studentCubit.updateStudent(
                            studentModel: studentFirebase.updateStudentData(
                                appCubit.studentModel!, appCubit.courseModel!),
                          );
                        } else {
                          studentCubit.updateStudent(
                            studentModel: studentFirebase.updateStudentData(
                                appCubit.studentModel!, appCubit.courseModel!),
                          );
                        }
                      },
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    ));
  }
}
