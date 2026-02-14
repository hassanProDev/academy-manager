import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/color_manager.dart';
import 'package:academy_manager/core/named_routes.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/custom_expansion_button.dart';
import 'package:academy_manager/core/widget/globale_text.dart';
import 'package:academy_manager/data/models/group_model.dart';
import 'package:academy_manager/presentation/admin/group/widgets/delete_group_dialog.dart';
import 'package:academy_manager/presentation/admin/group/widgets/update_group_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GroupExpansionTile extends StatelessWidget {
  GroupModel groupModel;
  int students;

  GroupExpansionTile({required this.groupModel, required this.students});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      child: ExpansionTile(
        leading: GlobalText(
          text: groupModel.name!,
          fontSize: SizeManager.size16,
          color: ColorManager.primaryColor,
        ),
        title: GlobalText(
          text: "(${groupModel.days})",
          fontSize: SizeManager.size16,
          color: ColorManager.primaryColor,
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(18.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                GlobalText(
                  text: AppString.instructor + ": " + groupModel.instructor,
                  fontSize: SizeManager.size16,
                  color: ColorManager.primaryColor,
                ),
                GlobalText(
                  text:
                      "${AppString.startDate}: ${groupModel.startDate!.day}-${groupModel.startDate!.month}-${groupModel.startDate!.year}  ${groupModel.startTime}",
                  fontSize: SizeManager.size16,
                  color: ColorManager.primaryColor,
                ),
                Row(
                  children: [
                    GlobalText(
                      text: "${AppString.tasks}: ${groupModel.tasks}",
                      fontSize: SizeManager.size16,
                      color: ColorManager.primaryColor,
                    ),
                    Spacer(),
                    CustomExpansionButton(
                      text: AppString.view,
                      color: ColorManager.orangeColor,
                      textColor: ColorManager.whiteColor,
                      onTap: () {
                        BlocProvider.of<AppCubit>(context).selectedGroup(groupModel);
                        Navigator.pushNamed(context, NamedRoutes.taskPage);
                      },
                    ),
                    SizedBox(
                      width: 8,
                    ),
                    CustomExpansionButton(
                      text: AppString.newTask,
                      onTap: () {
                        BlocProvider.of<AppCubit>(context)
                            .selectedGroup(groupModel);
                        Navigator.pushReplacementNamed(
                            context, NamedRoutes.addNewTaskPage);
                      },
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GlobalText(
                      text: "${AppString.students}: ${groupModel.students}",
                      fontSize: SizeManager.size16,
                      color: ColorManager.primaryColor,
                    ),
                    GlobalText(
                      text: groupModel.complete
                          ? AppString.complete
                          : "${AppString.need} ${students - groupModel.students}",
                      fontSize: SizeManager.size16,
                      color: groupModel.complete
                          ? ColorManager.greenColor
                          : ColorManager.errorColor,
                    )
                  ],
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
                            builder: (context) => UpdateGroupDialog(
                              groupModel: groupModel,
                            ),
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
                                DeleteGroupDialog(groupModel: groupModel),
                          );
                        },
                      ),
                      CustomExpansionButton(
                        text: AppString.view,
                        color: ColorManager.orangeColor,
                        textColor: ColorManager.whiteColor,
                        onTap: () {
                          BlocProvider.of<AppCubit>(context)
                              .selectedGroup(groupModel);
                          Navigator.pushNamed(context, NamedRoutes.studentPage);
                        },
                      ),
                      Visibility(
                        visible: (students - groupModel.students) > 0,
                        child: CustomExpansionButton(
                          text: AppString.add,
                          color: ColorManager.brownColor,
                          textColor: ColorManager.whiteColor,
                          onTap: () {
                            BlocProvider.of<AppCubit>(context)
                                .selectedGroup(groupModel);
                            Navigator.pushNamed(
                                context, NamedRoutes.addNewStudent);
                          },
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          )
        ],
        // controlAffinity: ListTileControlAffinity.leading,
      ),
    );
  }
}
