import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/color_manager.dart';
import 'package:academy_manager/core/named_routes.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/custom_expansion_button.dart';
import 'package:academy_manager/core/widget/globale_text.dart';
import 'package:academy_manager/data/models/student_model.dart';
import 'package:academy_manager/presentation/admin/student/widgets/delete_student_dialog.dart';
import 'package:academy_manager/presentation/admin/student/widgets/update_student_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

class StudentExpansionTile extends StatelessWidget {
  StudentModel studentModel;

  StudentExpansionTile({super.key, required this.studentModel});

  @override
  Widget build(BuildContext context) {
    final appCubit=BlocProvider.of<AppCubit>(context);
    return Card(elevation: 5,child: ExpansionTile(
      controlAffinity: ListTileControlAffinity.trailing,
      leading: GlobalText(
        text:
        "${studentModel.firstName} ${studentModel.secondName} ${studentModel.thirdName}",
        fontSize: SizeManager.size14,
        color: ColorManager.primaryColor,
      ),

      title: Container(),
      children: [
        Padding(
          padding:const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GlobalText(
                    text: "${AppString.phone}: ${studentModel.phone!}",
                    fontSize: SizeManager.size14,
                    color: ColorManager.primaryColor,
                  ),
                  CustomExpansionButton(text: AppString.call,onTap: ()async{
                    final Uri launchUri = Uri(
                      scheme: 'tel',
                      path: studentModel.phone,
                    );
                    await launchUrl(launchUri);
                  },),
                ],
              ),
              GlobalText(
                text: "${AppString.idKey}: ${studentModel.nationalId!}",
                fontSize: SizeManager.size14,
                color: ColorManager.primaryColor,
              ),
              GlobalText(
                text: "${AppString.paid}: ${studentModel.paid}",
                fontSize: SizeManager.size14,
                color: ColorManager.primaryColor,
              ),
              GlobalText(
                text: "${AppString.tasks}: ${studentModel.tasks}",
                fontSize: SizeManager.size14,
                color: ColorManager.primaryColor,
              ),
              GlobalText(
                text: "${AppString.attendanceCount}: ${studentModel.attendanceCount}",
                fontSize: SizeManager.size14,
                color: ColorManager.primaryColor,
              ),
              GlobalText(
                text: studentModel.signatureName!,
                fontSize: SizeManager.size14,
                color: ColorManager.primaryColor,
              ),
              GlobalText(
                text: studentModel.registrationDate.toString(),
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
                          builder: (context) => UpdateStudentDialog(studentModel: studentModel),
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
                              DeleteStudentDialog(studentModel: studentModel),
                        );
                      },
                    ),
                    CustomExpansionButton(
                      text: AppString.card,
                      color: ColorManager.orangeColor,
                      textColor: ColorManager.whiteColor,
                      onTap: (){
                        appCubit.selectedStudent(studentModel);
                        Navigator.pushNamed(context, NamedRoutes.studentCardPage);
                      },
                    ),
                    Visibility(
                      visible: appCubit.courseModel!.price != studentModel.paid,
                      child: CustomExpansionButton(
                        text: AppString.pay,
                        color: ColorManager.brownColor,
                        textColor: ColorManager.whiteColor,
                        onTap: (){
                          appCubit.selectedStudent(studentModel);
                          Navigator.pushNamed(context, NamedRoutes.studentPayPage);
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
    ),);
  }
}
