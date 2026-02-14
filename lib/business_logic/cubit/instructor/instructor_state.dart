part of 'instructor_cubit.dart';

@immutable
abstract class InstructorState {}

class InstructorInitial extends InstructorState {}

class InstructorAdded extends InstructorState {}

class InstructorFailure extends InstructorState {}

class GetInstructorSuccess extends InstructorState {
  final String message;
  InstructorModel instructorModel;
  GetInstructorSuccess(this.message,this.instructorModel);
}

class GetInstructorFailure extends InstructorState {
  final String message;

  GetInstructorFailure(this.message);
}
class GetInstructorsSuccess extends InstructorState {
  final String message;
  List<InstructorModel>? matchesInstructor=[];
  GetInstructorsSuccess(this.message,{this.matchesInstructor});
}

class GetInstructorsFailure extends InstructorState {
  final String message;

  GetInstructorsFailure(this.message);
}

class UpdateInstructorSuccess extends InstructorState {
  final String message;

  UpdateInstructorSuccess(this.message);
}

class UpdateInstructorLoading extends InstructorState {

}

class UpdateInstructorFailure extends InstructorState {
  final String message;

  UpdateInstructorFailure(this.message);
}

class DeleteInstructorSuccess extends InstructorState {
  final String message;

  DeleteInstructorSuccess(this.message);
}

class DeleteInstructorFailure extends InstructorState {
  final String message;

  DeleteInstructorFailure(this.message);
}
