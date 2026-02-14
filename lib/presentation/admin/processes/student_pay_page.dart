import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/business_logic/cubit/student/student_cubit.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/color_manager.dart';
import 'package:academy_manager/core/errors_message.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/custom_button.dart';
import 'package:academy_manager/core/widget/custom_textformfield.dart';
import 'package:academy_manager/core/widget/global_rich_text.dart';
import 'package:academy_manager/core/widget/globale_text.dart';
import 'package:academy_manager/core/widget/loading_progress.dart';
import 'package:academy_manager/core/widget/student_pay_card.dart';
import 'package:academy_manager/data/remote/student_firebase.dart';
import 'package:academy_manager/utils/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

class StudentPayPage extends StatelessWidget {
  final formKey = GlobalKey<FormState>();
  StudentFirebase studentFirebase = StudentFirebase();

  @override
  Widget build(BuildContext context) {
    final appCubit = BlocProvider.of<AppCubit>(context);
    final studentCubit = BlocProvider.of<StudentCubit>(context);
    return SafeArea(
        child: BlocListener<AppCubit, AppState>(
      listener: (context, state) {
        if (state is StudentPaySuccess) {
          showSnackBar(context, state.message);
          Navigator.pop(context);
        }
        if (state is StudentPayFailure) {
          showSnackBar(context, state.message);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: GlobalRichText(text: "${AppString.pay} "),
        ),
        body: BlocBuilder<AppCubit, AppState>(
          builder: (context, state) {
            if (state is StudentPayLoading) {
              return const LoadingProgress();
            }
            if (appCubit.studentModel!.paid == appCubit.studentModel!.price) {
              return Center(
                child: Card(
                  elevation: 4.0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Container(
                    padding: EdgeInsets.all(16.0),
                    child: Column(mainAxisSize: MainAxisSize.min,
                      children: [
                        GlobalText(
                          text:
                              'Name: ${appCubit.studentModel!.firstName} ${appCubit.studentModel!.secondName} ${appCubit.studentModel!.thirdName}',
                          color: ColorManager.blackColor,
                          fontWeight: FontWeight.bold,
                          fontSize: SizeManager.size14,
                        ),
                        SizedBox(height: 16.0),
                        GlobalText(
                          text:
                              "${AppString.phone}: ${appCubit.studentModel!.phone}",
                          fontSize: SizeManager.size14,
                          color: Colors.grey[700],
                        ),
                        SizedBox(height: 8.0),
                        GlobalText(
                          text:
                              "${AppString.idKey}: ${appCubit.studentModel!.nationalId}",
                          fontSize: SizeManager.size14,
                          color: Colors.grey[700],
                        ),
                        SizedBox(height: 8.0),
                        GlobalRichText(
                          text: AppString.paidStudent,
                          fontSize: SizeManager.size14,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }
            return SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: SizeManager.size14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(
                        height: 10.h,
                      ),
                      StudentPayCard(studentModel: appCubit.studentModel!),
                      CustomTextFormField(
                        text: AppString.pay,
                        controller: studentFirebase.paid,
                        validator: (value) {
                          if (value!.isEmpty ||
                              studentCubit.studentFirebase.paid.text != "") {
                            return ErrorMessage.pleaseEnterAnyValue;
                          }
                          if (double.parse(value) <= 0) {
                            return ErrorMessage.invalidPrice;
                          }
                          if (double.parse(value) +
                                  appCubit.studentModel!.paid >
                              appCubit.studentModel!.price) {
                            return "${ErrorMessage.invalidPriceYouNeedPayMaximum} ${appCubit.studentModel!.price - appCubit.studentModel!.paid} ${AppString.pound}";
                          }
                        },
                      ),
                      CustomButton(
                        text: AppString.pay,
                        onTap: () {
                          if (formKey.currentState!.validate()) {
                            appCubit.studentPay(
                                id: appCubit.studentModel!.id!,
                                paid: double.parse(studentFirebase.paid.text));
                          }
                        },
                      )
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    ));
  }
}
