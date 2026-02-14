import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/named_routes.dart';
import 'package:academy_manager/core/widget/custom_button.dart';
import 'package:academy_manager/core/widget/global_rich_text.dart';
import 'package:academy_manager/core/widget/globale_text.dart';
import 'package:academy_manager/core/widget/student_task_card.dart';
import 'package:academy_manager/core/widget/task_card.dart';
import 'package:academy_manager/utils/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StudentTaskRecord extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final appCubit = BlocProvider.of<AppCubit>(context);
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: GlobalRichText(
            text: AppString.task,
          ),
        ),
        body: BlocListener<AppCubit, AppState>(
          listener: (context, state) {
            if (state is StudentTaskQrSuccess) {
              showSnackBar(context, state.message);
              Navigator.pushReplacementNamed(
                  context, NamedRoutes.confirmedTaskRecord);
            }
            if (state is StudentTaskQrFailure) {
              showSnackBar(context, state.message);
            }
          },
          child: ListView(
            children: [
              TaskCard(taskModel: appCubit.taskModel!),
              CustomButton(
                text: AppString.confirmStudent,
                onTap: () {
                  appCubit.studentTaskQR(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
