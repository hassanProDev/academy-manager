import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/color_manager.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/custom_button.dart';
import 'package:academy_manager/core/widget/global_rich_text.dart';
import 'package:academy_manager/core/widget/globale_text.dart';
import 'package:academy_manager/core/widget/loading_progress.dart';
import 'package:academy_manager/core/widget/student_attendance_card.dart';
import 'package:academy_manager/data/remote/student_firebase.dart';
import 'package:academy_manager/utils/helper_methods.dart';
import 'package:academy_manager/utils/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

class StudentAttedancePage extends StatelessWidget {
  final formKey = GlobalKey<FormState>();
  StudentFirebase studentFirebase = StudentFirebase();

  @override
  Widget build(BuildContext context) {
    final appCubit = BlocProvider.of<AppCubit>(context);
    return SafeArea(
      child: BlocListener<AppCubit, AppState>(
        listener: (context, state) {
          if (state is StudentAttendanceSuccess) {
            showSnackBar(context, state.message);
            Navigator.pop(context);
          }
          if (state is StudentAttendanceFailure) {
            showSnackBar(context, state.message);
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: GlobalRichText(text: "${AppString.attendance} "),
          ),
          body: BlocBuilder<AppCubit, AppState>(
            builder: (context, state) {
              if (state is StudentAttendanceLoading) {
                return const LoadingProgress();
              }
              if (!appCubit.studentModel!.daysOfWeek!.contains(
                DateTime.now().weekday.toString(),
              )) {
                return Center(
                  child: GlobalRichText(
                    text: "your sessions ${appCubit.studentModel!.days} only.",
                    fontSize: SizeManager.size14,
                  ),
                );
              }
              if (appCubit.studentModel!.courseSession <
                  countDaysLikeToDayLeft(
                    appCubit.studentModel!.startDate,
                    appCubit.studentModel!.daysOfWeek!,
                  )) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: SizeManager.size14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: 10.h),

                      ///
                      StudentAttendanceCard(
                        studentModel: appCubit.studentModel!,
                      ),

                      ///
                      Spacer(),
                      GlobalText(
                        text: "Your Course Ended",
                        fontSize: SizeManager.size22,
                        fontWeight: FontWeight.bold,
                      ),
                      SizedBox(height: 10.h),
                    ],
                  ),
                );
              }
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: SizeManager.size14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 10.h),

                    ///
                    StudentAttendanceCard(studentModel: appCubit.studentModel!),

                    ///
                    Spacer(),
                    appCubit.studentModel!.lastAttendanceDate == null
                        ? CustomButton(
                            text: AppString.attendance,
                            onTap: () {
                              appCubit.studentAttendance();
                            },
                          )
                        : isSameDate(appCubit.studentModel!.lastAttendanceDate!)
                        ? GlobalText(
                            text: "Already Attended",
                            fontSize: SizeManager.size22,
                            fontWeight: FontWeight.bold,
                          )
                        : CustomButton(
                            text: AppString.attendance,
                            onTap: () {
                              appCubit.studentAttendance();
                            },
                          ),
                    SizedBox(height: 10.h),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
