import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/color_manager.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/card_container.dart';
import 'package:academy_manager/core/widget/globale_text.dart';
import 'package:academy_manager/data/models/student_model.dart';
import 'package:flutter/material.dart';

class StudentPayCard extends StatelessWidget {
  StudentModel studentModel;

  StudentPayCard({super.key, required this.studentModel});

  @override
  Widget build(BuildContext context) {
    return CardContainer(children: [
      GlobalText(
        text:
            'Name: ${studentModel.firstName} ${studentModel.secondName} ${studentModel.thirdName}',
        color: ColorManager.blackColor,
        fontWeight: FontWeight.bold,
        fontSize: SizeManager.size14,
      ),
      SizedBox(height: 16.0),
      GlobalText(
        text: "${AppString.phone}: ${studentModel.phone}",
        fontSize: SizeManager.size14,
        color: Colors.grey[700],
      ),
      SizedBox(height: 8.0),
      GlobalText(
        text: "${AppString.idKey}: ${studentModel.nationalId}",
        fontSize: SizeManager.size14,
        color: Colors.grey[700],
      ),
      SizedBox(height: 8.0),
      GlobalText(
        text: "${AppString.paid}:${studentModel.paid}",
        fontSize: SizeManager.size14,
        fontWeight: FontWeight.bold,
        color: Colors.green,
      ),
      SizedBox(height: 8.0),
      GlobalText(
        text: "${AppString.mustPay}: ${studentModel.price - studentModel.paid}",
        fontSize: SizeManager.size14,
        fontWeight: FontWeight.bold,
        color: ColorManager.errorColor,
      ),
      SizedBox(height: 16.0),
      Divider(
        color: Colors.grey[400],
        thickness: 1.0,
      ),
      SizedBox(height: 16.0),
      GlobalText(
        text: 'Course Name: ${studentModel.courseName}',
        fontSize: SizeManager.size14,
        color: ColorManager.blackColor,
        fontWeight: FontWeight.bold,
      ),
      SizedBox(height: 8.0),
      GlobalText(
        text: '${studentModel.days}',
        fontSize: SizeManager.size14,
        color: Colors.green,
        fontWeight: FontWeight.bold,
      ),
      SizedBox(height: 8.0),
      GlobalText(
        text: "${AppString.coursePrice}: ${studentModel.price}",
        fontSize: SizeManager.size14,
        color: Colors.grey[700],
      ),
    ]);
  }
}
