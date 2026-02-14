part of 'course_cubit.dart';

@immutable
abstract class CourseState {}

class CourseInitial extends CourseState {}

class AddCourseSuccess extends CourseState {
  final String message;

  AddCourseSuccess(this.message);
}

class AddCourseLoading extends CourseState {

}

class AddCourseFailure extends CourseState {
  final String message;

  AddCourseFailure(this.message);
}

class GetCourseSuccess extends CourseState {
  final String message;

  GetCourseSuccess(this.message);
}

class GetCourseFailure extends CourseState {
  final String message;

  GetCourseFailure(this.message);
}

class GetAllCourseSuccess extends CourseState {
  final String message;
  List<CourseModel> coursesList=[];
  GetAllCourseSuccess(this.message,this.coursesList);
}

class GetAllCourseFailure extends CourseState {
  final String message;

  GetAllCourseFailure(this.message);
}

class UpdateCourseSuccess extends CourseState {
  final String message;

  UpdateCourseSuccess(this.message);
}

class UpdateCourseLoading extends CourseState {

}

class UpdateCourseFailure extends CourseState {
  final String message;

  UpdateCourseFailure(this.message);
}

class DeleteCourseSuccess extends CourseState {
  final String message;

  DeleteCourseSuccess(this.message);
}

class DeleteCourseFailure extends CourseState {
  final String message;

  DeleteCourseFailure(this.message);
}

class DeleteAllCourseSuccess extends CourseState {
  final String message;

  DeleteAllCourseSuccess(this.message);
}

class DeleteAllCourseFailure extends CourseState {
  final String message;

  DeleteAllCourseFailure(this.message);
}
