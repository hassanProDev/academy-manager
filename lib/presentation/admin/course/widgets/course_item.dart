import 'package:academy_manager/business_logic/cubit/app/app_cubit.dart';
import 'package:academy_manager/core/color_manager.dart';
import 'package:academy_manager/core/named_routes.dart';
import 'package:academy_manager/core/size_manager.dart';
import 'package:academy_manager/core/widget/globale_text.dart';
import 'package:academy_manager/data/models/course_model.dart';
import 'package:academy_manager/presentation/admin/course/widgets/custom_course_dialg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CourseItem extends StatelessWidget {
  final CourseModel courseModel;
  const CourseItem({super.key,required this.courseModel});
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topRight,
      children: [
        InkWell(
          onTap: () {
            BlocProvider.of<AppCubit>(context).selectedCourse(courseModel);

            Navigator.pushNamed(context, NamedRoutes.groupPage);
          },
          child: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(),
            child: Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(18),
                    decoration: BoxDecoration(
                        color: ColorManager.grayOpacityColor,
                        borderRadius: BorderRadius.circular(35)),
                    child: Icon(
                      Icons.roofing,
                      size: 50,
                      color: ColorManager.primaryColor,
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  GlobalText(
                    text: courseModel.name!,
                    fontSize: SizeManager.size18,
                    color: ColorManager.blueColor,
                    fontWeight: FontWeight.bold,
                  )
                ],
              ),
            ),
          ),
        ),
        InkWell(
          onTap: () {
            showDialog(
              context: context,
              builder: (context) => CustomCourseDialog(courseModel: courseModel,),
            );
          },
          child: Container(
            padding: EdgeInsets.all(22),
            child: Icon(
              Icons.info_outline_rounded,
              color: ColorManager.orangeColor,
            ),
          ),
        )
      ],
    );
  }
}
