import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProcessModel {
  void Function(BuildContext context)? onTap;
  String title;
  String description;
  IconData icon;

  ProcessModel(
      {this.onTap,
      required this.title,
      required this.description,
      required this.icon});
}

List<ProcessModel> processData = [
  ProcessModel(
      title: AppString.student,
      description: "",
      icon: Icons.calendar_today,
      onTap: (context) {
        BlocProvider.of<AppCubit>(context).studentAttendanceQR(context);
      }),
  // ProcessModel(
  //   title: AppString.instructor,
  //   description: "",
  //   icon: Icons.calendar_month,
  //   onTap: (context) {
  //     // BlocProvider.of<AppCubit>(context).studentQR();
  //   },
  // ),
  ProcessModel(
    title: AppString.pay,
    description: "",
    icon: Icons.payment,
    onTap: (context) {
      BlocProvider.of<AppCubit>(context).studentPayQR(context);
    },
  ),
  ProcessModel(
    title: AppString.task,
    description: "",
    icon: Icons.task,
    onTap: (context) {
      BlocProvider.of<AppCubit>(context).fetchRoute(context,AppString.confirm);
    },
  ),ProcessModel(
    title:  AppString.update,
    description:"",
    icon: Icons.update,
    onTap: (context) {
      BlocProvider.of<AppCubit>(context).fetchRoute(context, AppString.update.toLowerCase());
    },
  ),
  // ProcessModel(
  //   title: AppString.updateStudent,
  //   description: "",
  //   icon: Icons.update,
  //   onTap: (context) {
  //     BlocProvider.of<AppCubit>(context).updateStudentQR(context);
  //   },
  // ),
];