part of 'student_cubit.dart';

@immutable
abstract class StudentState {}

class StudentInitial extends StudentState {}

class GetAllStudentsSuccess extends StudentState {
  final String message;
  List<StudentModel> allStudent = [];

  GetAllStudentsSuccess(this.message, this.allStudent);
}

class GetAllStudentsFailure extends StudentState {
  final String message;

  GetAllStudentsFailure(this.message);
}

class GetStudentSuccess extends StudentState{
  final String message;
  StudentModel studentModel;

  GetStudentSuccess(this.message, this.studentModel);
}

class GetStudentFailure extends StudentState {
  final String message;

  GetStudentFailure(this.message);
}

class AddStudentSuccess extends StudentState {
  final String message;

  AddStudentSuccess(this.message);
}

class AddStudentLoading extends StudentState {}

class AddStudentFailure extends StudentState {
  final String message;

  AddStudentFailure(this.message);
}

class UpdateStudentSuccess extends StudentState {
  final String message;

  UpdateStudentSuccess(this.message);
}

class UpdateStudentLoading extends StudentState {}

class UpdateStudentFailure extends StudentState {
  final String message;

  UpdateStudentFailure(this.message);
}

class DeleteStudentSuccess extends StudentState {
  final String message;

  DeleteStudentSuccess(this.message);
}

class DeleteStudentFailure extends StudentState {
  final String message;

  DeleteStudentFailure(this.message);
}
