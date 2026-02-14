import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/color_manager.dart';
import 'package:academy_manager/core/named_routes.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/globale_text.dart';
import 'package:academy_manager/data/models/group_model.dart';
import 'package:academy_manager/presentation/admin/course/widgets/custom_dialog_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

class UpdateGroupDialog extends StatelessWidget {
  GroupModel groupModel;

  UpdateGroupDialog({super.key, required this.groupModel});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: ColorManager.grayOpacityColor,
      elevation: 0,
      contentTextStyle: TextStyle(
        color: ColorManager.blackColor,
        fontSize: SizeManager.size14,
        fontWeight: FontWeight.w500,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(32.0),
      ),
      title: Center(
          child: GlobalText(
        text: "${groupModel.name} ${groupModel.days} ${groupModel.startTime}",
        fontWeight: FontWeight.bold,
        fontSize: SizeManager.size18,
        color: ColorManager.primaryColor,
      )),
      content: Container(
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(15)),
        padding: EdgeInsets.all(10.sp),
        child: GlobalText(
          text:
              "${AppString.areYouSure} ${AppString.update} ${AppString.group}",
          fontSize: SizeManager.size14,
          color: ColorManager.blackColor,
        ),
      ),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            CustomDialogButton(
              text: AppString.cancel,
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            CustomDialogButton(
              text: AppString.update,
              color: ColorManager.primaryColor,
              textColor: Colors.white,
              onPressed: () {
                BlocProvider.of<AppCubit>(context).selectedGroup(groupModel);
                Navigator.pop(context);
                Navigator.pushNamed(context, NamedRoutes.updateGroup);
              },
            ),
          ],
        ),
      ],
    );
  }
}
