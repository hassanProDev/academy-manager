import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/business_logic/cubit/group/group_cubit.dart';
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

class AddStudentPage extends StatelessWidget {
  AddStudentPage({super.key});

  final formKey = GlobalKey<FormState>();
  final StudentFirebase studentFirebase=StudentFirebase();
  @override
  Widget build(BuildContext context) {
    final studentCubit = BlocProvider.of<StudentCubit>(context);
    final appCubit = BlocProvider.of<AppCubit>(context);
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        title: GlobalRichText(
          text: AppString.addNewStudent,
        ),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: BlocListener<StudentCubit, StudentState>(
            listener: (context, state) {
              if (state is AddStudentFailure) {
                showSnackBar(context, state.message);
              }
              if (state is AddStudentSuccess) {
                BlocProvider.of<GroupCubit>(context).updateGroupStudent(
                    students: appCubit.groupModel!.students + 1,
                    groupId: appCubit.groupModel!.id!);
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
                  if (state is AddStudentLoading) {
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
                        visible: appCubit.courseModel!.price!=0,
                        child: CustomTextFormField(
                          text: AppString.paid,
                          regexCondition: RegexManager.priceRegex,
                          controller: studentFirebase.paid,
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value==null ||
                                studentFirebase.paid.text == "") {
                              return ErrorMessage.pleaseEnterAnyValue;
                            }
                            if (double.parse(value) < 0) {
                              return ErrorMessage.invalidPrice;
                            }
                            if (double.parse(value) >
                                appCubit.courseModel!.price) {
                              return "${ErrorMessage.invalidPriceYouNeedPayMaximum} ${appCubit.courseModel!.price} ${AppString.pound}";
                            }
                          },
                        ),
                      ),
                      CustomButton(
                        text: AppString.add,
                        onTap: () {
                          if (formKey.currentState!.validate()) {
                            studentCubit.addStudent(
                              studentModel: studentFirebase
                                  .studentData(appCubit.groupModel!,appCubit.courseModel!),groupStudent: appCubit.groupModel!.students
                            );
                          }
                        },
                      )
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    ));
  }
}
