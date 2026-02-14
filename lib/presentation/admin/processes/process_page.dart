import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/named_routes.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/global_rich_text.dart';
import 'package:academy_manager/data/models/process_model.dart';
import 'package:academy_manager/presentation/admin/processes/widget/process_item.dart';
import 'package:academy_manager/utils/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProcessPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    print(DateTime.monday);
    return SafeArea(
      child: BlocListener<AppCubit, AppState>(
        listener: (context, state) {
          if (state is StudentPayQrSuccess) {
            showSnackBar(context, state.message);
            Navigator.pushNamed(context, NamedRoutes.studentPayPage);
          }
          if (state is StudentPayQrFailure) {
            showSnackBar(context, state.message);
          }
          if (state is StudentAttendanceQrSuccess) {
            showSnackBar(context, state.message);
            Navigator.pushNamed(context, NamedRoutes.studentAttendancePage);
          }
          if (state is StudentAttendanceQrFailure) {
            showSnackBar(context, state.message);
          }
          if (state is TaskQrSuccess) {
            showSnackBar(context, state.message);
            Navigator.pushNamed(context, NamedRoutes.studentTaskRecordPage);
          }
          if (state is TaskQrFailure) {
            showSnackBar(context, state.message);
          }
          if (state is UpdateTaskQrSuccess) {
            showSnackBar(context, state.message);
            Navigator.pushNamed(context, NamedRoutes.updateTaskPage);
          }
          if (state is UpdateTaskQrFailure) {
            showSnackBar(context, state.message);
          }
          if (state is UpdateStudentQrSuccess) {
            showSnackBar(context, state.message);
            Navigator.pushNamed(context, NamedRoutes.updateStudent);
          }
          if (state is UpdateStudentQrFailure) {
            showSnackBar(context, state.message);
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: GlobalRichText(text: AppString.process),
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(
              vertical: SizeManager.size18,
              horizontal: SizeManager.size14,
            ),
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 6,
                crossAxisSpacing: 6,
              ),
              itemCount: processData.length,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                // return Card(elevation: 9,child: Container(),);
                return ProcessItem(processModel: processData[index]);
              },
            ),
          ),
        ),
      ),
    );
  }
}
