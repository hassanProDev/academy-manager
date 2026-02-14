import 'package:academy_manager/core/errors_message.dart';
import 'package:academy_manager/core/success_message.dart';
import 'package:academy_manager/data/models/course_model.dart';
import 'package:academy_manager/data/remote/course_firebase.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';

part 'course_state.dart';

class CourseCubit extends Cubit<CourseState> {
  CourseCubit() : super(CourseInitial());
  CourseFirebase courseFirebase = CourseFirebase();

  Future<void> addCourse({required CourseModel courseModel}) async {
    emit(AddCourseLoading());
    try {
      await courseFirebase.addCourse(courseModel: courseModel);
      emit(AddCourseSuccess(SuccessMessage.addCourseSuccess));
    } catch (e) {
      emit(AddCourseFailure(ErrorMessage.addCourseFailure));
    }
  }

  void getAllCourses() {
    List<CourseModel> allCourses = [];
    try {
      courseFirebase.getAllCourses().listen((event) {
        allCourses = event.docs.map((e) => e.data()).toList();

        emit(GetAllCourseSuccess(
            SuccessMessage.getAllCoursesSuccess, allCourses));
      });
    } catch (e) {
      emit(GetAllCourseFailure(ErrorMessage.getAllCoursesFailure));
    }
  }

  Future<void> updateCourse({required CourseModel courseModel}) async {
    emit(UpdateCourseLoading());
    try {
      await courseFirebase.updateCourse(courseModel: courseModel);
      emit(UpdateCourseSuccess(SuccessMessage.updateCourseSuccess));
    } catch (e) {
      emit(UpdateCourseFailure(ErrorMessage.updateCourseFailure));
    }
  }

  Future<void> deleteCourse({required CourseModel courseModel}) async {
    try {
      await courseFirebase.deleteCourse(courseModel: courseModel);
      emit(DeleteCourseSuccess(SuccessMessage.deleteCourseSuccess));
    } catch (e) {
      emit(DeleteCourseFailure(ErrorMessage.deleteCourseFailure));
    }
  }
}
