import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/color_manager.dart';
import 'package:academy_manager/core/named_routes.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/custom_expansion_button.dart';
import 'package:academy_manager/core/widget/globale_text.dart';
import 'package:academy_manager/data/models/task_model.dart';
import 'package:academy_manager/presentation/admin/task/widgets/delete_task_dialog.dart';
import 'package:academy_manager/presentation/admin/task/widgets/update_task_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TaskExpansionTile extends StatelessWidget {
  TaskModel taskModel;

  TaskExpansionTile({super.key, required this.taskModel});

  @override
  Widget build(BuildContext context) {
    final appCubit = BlocProvider.of<AppCubit>(context);
    return Card(
      elevation: 5,
      child: ExpansionTile(
        controlAffinity: ListTileControlAffinity.trailing,
        leading: GlobalText(
          text: "${taskModel.taskNumber}",
          fontSize: SizeManager.size14,
          color: ColorManager.primaryColor,
        ),
        title: GlobalText(
          text: "${AppString.task}: ${taskModel.name}",
          fontSize: SizeManager.size14,
          color: ColorManager.primaryColor,
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                GlobalText(
                  text:
                      "${TimeOfDay(hour: taskModel.startDate!.hour, minute: taskModel.startDate!.minute).format(context)}",
                  fontSize: SizeManager.size14,
                  color: ColorManager.primaryColor,
                ),
                GlobalText(
                  text:
                      "${taskModel.startDate!.year}-${taskModel.startDate!.month}-${taskModel.startDate!.day}",
                  fontSize: SizeManager.size14,
                  color: ColorManager.primaryColor,
                ),
                GlobalText(
                  text: "${AppString.instructor}: ${taskModel.signatureName!}",
                  fontSize: SizeManager.size14,
                  color: ColorManager.primaryColor,
                ),
                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      CustomExpansionButton(
                        text: AppString.update,
                        color: ColorManager.primaryColor,
                        textColor: Colors.white,
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (context) =>
                                UpdateTaskDialog(taskModel: taskModel),
                          );
                        },
                      ),
                      CustomExpansionButton(
                        text: AppString.delete,
                        color: ColorManager.errorColor,
                        textColor: Colors.white,
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (context) =>
                                DeleteTaskDialog(taskModel: taskModel),
                          );
                        },
                      ),
                      CustomExpansionButton(
                        text: AppString.card,
                        color: ColorManager.orangeColor,
                        textColor: ColorManager.whiteColor,
                        onTap: () {
                          appCubit.selectedTask(taskModel);
                          Navigator.pushNamed(
                              context, NamedRoutes.taskCardPage);
                        },
                      ),
                    ],
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
