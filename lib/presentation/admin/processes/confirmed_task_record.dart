import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/named_routes.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/custom_button.dart';
import 'package:academy_manager/core/widget/global_rich_text.dart';
import 'package:academy_manager/core/widget/globale_text.dart';
import 'package:academy_manager/core/widget/loading_progress.dart';
import 'package:academy_manager/core/widget/student_task_card.dart';
import 'package:academy_manager/utils/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ConfirmedTaskRecord extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final appCubit = BlocProvider.of<AppCubit>(context);
    return BlocListener<AppCubit, AppState>(
      listener: (context, state) {
        if (state is StudentAttendanceFailure) {
          showSnackBar(context, state.message);
        }
        if (state is StudentTaskRecordSuccess) {
          showSnackBar(context, state.message);
          Navigator.pushReplacementNamed(
              context, NamedRoutes.studentTaskRecordPage);
        }
      },
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            title: GlobalRichText(
              text: AppString.task,
            ),
          ),
          body: BlocBuilder<AppCubit, AppState>(builder: (context, state) {
            if (state is StudentTaskRecordLoading) {
              return const LoadingProgress();
            }
            return Padding(
              padding: EdgeInsets.symmetric(
                horizontal: SizeManager.size14,
                vertical: SizeManager.size18,
              ),
              child: ListView(
                children: [
                  StudentTaskCard(studentModel: appCubit.studentModel!),
                  SizedBox(
                    height: SizeManager.size18,
                  ),
                  appCubit.studentModel!.confirmedTasks!
                          .contains(appCubit.taskModel!.id!)
                      ? GlobalText(
                          text: AppString.youDidThisTask,
                          fontWeight: FontWeight.bold,
                          fontSize: SizeManager.size14,
                        )
                      : CustomButton(
                          text: AppString.done,
                          onTap: () {
                            appCubit.studentTaskRecord();
                            Navigator.pop(context);
                          },
                        ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
