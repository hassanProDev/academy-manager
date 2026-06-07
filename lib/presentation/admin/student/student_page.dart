import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/business_logic/cubit/student/student_cubit.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/named_routes.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/custom_button.dart';
import 'package:academy_manager/core/widget/custom_textformfield.dart';
import 'package:academy_manager/core/widget/global_rich_text.dart';
import 'package:academy_manager/core/widget/not_found_data_widget.dart';
import 'package:academy_manager/data/remote/student_firebase.dart';
import 'package:academy_manager/presentation/admin/group/widgets/custom_group_drawer.dart';
import 'package:academy_manager/presentation/admin/student/widgets/student_expansion_tile.dart';
import 'package:academy_manager/utils/excel.dart';
import 'package:academy_manager/utils/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

class StudentPage extends StatelessWidget {
  StudentFirebase studentFirebase = StudentFirebase();

  @override
  Widget build(BuildContext context) {
    final studentCubit = BlocProvider.of<StudentCubit>(context);
    final appCubit = BlocProvider.of<AppCubit>(context);
    int success = 0;
    int error = 0;
    return BlocListener<StudentCubit, StudentState>(
      listener: (context, state) {
        if (state is GetAllStudentsFailure && error < 1) {
          showSnackBar(context, state.message);
          error++;
        }
        if (state is GetAllStudentsSuccess && success < 1) {
          showSnackBar(context, state.message);
          success++;
        }
      },
      child: Scaffold(
        appBar: AppBar(title: GlobalRichText(text: AppString.students)),
        body: Padding(
          padding: EdgeInsets.symmetric(
            vertical: SizeManager.size18,
            horizontal: SizeManager.size14,
          ),
          child: BlocBuilder<StudentCubit, StudentState>(
            builder: (context, state) {
              studentCubit.getAllStudentsOfGroup(
                groupModel: appCubit.groupModel!,
              );
              if (state is GetAllStudentsSuccess) {
                studentCubit.studentFirebase.getSuggestionStudent(
                  studentFirebase.search.text,
                );
                return Column(
                  children: [
                    SizedBox(height: 2.h),
                    CustomButton(
                      text: AppString.generateExcel,
                      onTap: () {
                        createExcel(state.allStudent,appCubit.groupModel!);
                      },
                    ),
                    SizedBox(height: 2.h),
                    CustomTextFormField(
                      text: AppString.search,
                      controller: studentFirebase.search,
                      iconData: Icons.close,
                      onClick: () {
                        studentFirebase.search.clear();
                      },
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: state.allStudent.length,
                        itemBuilder: (context, index) {
                          return StudentExpansionTile(
                            studentModel: state.allStudent[index],
                          );
                        },
                      ),
                    ),
                  ],
                );
              }
              return const NotFoundDataWidget(
                message: AppString.studentsNotFound,
              );
            },
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.pushNamed(context, NamedRoutes.addNewStudent);
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
