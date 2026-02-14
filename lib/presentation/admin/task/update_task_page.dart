import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/business_logic/cubit/task/task_cubit.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/named_routes.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/custom_button.dart';
import 'package:academy_manager/core/widget/custom_textformfield.dart';
import 'package:academy_manager/core/widget/global_rich_text.dart';
import 'package:academy_manager/core/widget/loading_progress.dart';
import 'package:academy_manager/data/remote/task_firebase.dart';
import 'package:academy_manager/utils/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UpdateTaskPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final taskCubit = BlocProvider.of<TaskCubit>(context);
    final appCubit = BlocProvider.of<AppCubit>(context);
    TaskFirebase taskFirebase = TaskFirebase();
    return SafeArea(
      child: BlocListener<TaskCubit, TaskState>(
        listener: (context, state) {
          if (state is UpdateTaskSuccess) {
            showSnackBar(context, state.message);
            appCubit.selectedTask(state.taskModel);
            Navigator.pushReplacementNamed(context, NamedRoutes.taskCardPage);
          }
          if (state is UpdateTaskFailure) {
            showSnackBar(context, state.message);
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: GlobalRichText(
              text: AppString.updateTask,
            ),
          ),
          body: BlocBuilder<TaskCubit, TaskState>(
            builder: (context, state) {
              if (state is UpdateTaskLoading) {
                return const LoadingProgress();
              }
              return Padding(
                padding: EdgeInsets.symmetric(
                    vertical: SizeManager.size18,
                    horizontal: SizeManager.size14),
                child: Column(
                  children: [
                    CustomTextFormField(
                      text: AppString.subject,
                      controller: taskFirebase.subject,
                    ),
                    Expanded(
                      child: Scrollbar(
                        child: TextFormField(
                          controller: taskFirebase.task,
                          maxLines: null,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: AppString.task,
                          ),
                        ),
                      ),
                    ),
                    CustomButton(
                      text: AppString.update,
                      onTap: () {
                        taskCubit.updateTask(
                            taskModel: taskFirebase
                                .updateTaskData(appCubit.taskModel!));
                      },
                    ),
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
