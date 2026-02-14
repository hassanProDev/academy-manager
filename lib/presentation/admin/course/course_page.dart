import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/business_logic/cubit/course/course_cubit.dart';
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/named_routes.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/global_rich_text.dart';
import 'package:academy_manager/core/widget/not_found_data_widget.dart';
import 'package:academy_manager/presentation/admin/course/widgets/course_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CoursePage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: GlobalRichText(text: AppString.trainingManager),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(vertical: SizeManager.size18, horizontal: SizeManager.size14),
          child:
              BlocBuilder<CourseCubit, CourseState>(builder: (context, state) {
            BlocProvider.of<CourseCubit>(context).getAllCourses();
            if(state is GetAllCourseSuccess) {
              return GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 6,
                  crossAxisSpacing: 6,
                ),
                physics: const BouncingScrollPhysics(),
                itemCount: state.coursesList.length,
                itemBuilder: (context, index) {
                  return CourseItem(courseModel: state.coursesList[index],);
                },
              );
            }
            return const NotFoundDataWidget(message: AppString.coursesNotFound,);
          }),
        ),
        floatingActionButton: FloatingActionButton(
          child: const Icon(Icons.add),
          onPressed: () {
            BlocProvider.of<AppCubit>(context).changePaidState(false);
            Navigator.pushNamed(context, NamedRoutes.addNewCourse);
          },
        ),
      ),
    );
  }
}
