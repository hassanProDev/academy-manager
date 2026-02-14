import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/business_logic/cubit/task/task_cubit.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/global_rich_text.dart';
import 'package:academy_manager/core/widget/not_found_data_widget.dart';
import 'package:academy_manager/presentation/admin/task/widgets/task_expanssion_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TaskPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: GlobalRichText(text: AppString.tasks),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(
            vertical: SizeManager.size18,
            horizontal: SizeManager.size14,
          ),
          child: BlocBuilder<TaskCubit, TaskState>(
            builder: (context, state) {
              BlocProvider.of<TaskCubit>(context).getAllTasks(groupModel: BlocProvider.of<AppCubit>(context).groupModel!);
              if (state is GetAllTasksSuccess) {
                return Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        itemCount: state.allTasks.length,
                        itemBuilder: (context, index) {
                          return TaskExpansionTile(taskModel: state.allTasks[index]);
                        },
                      ),
                    ),
                  ],
                );
              }
              return NotFoundDataWidget();
            },
          ),
        ),
      ),
    );
  }
}
