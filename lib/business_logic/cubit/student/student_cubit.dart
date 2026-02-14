import 'package:academy_manager/core/errors_message.dart';
import 'package:academy_manager/core/success_message.dart';
import 'package:academy_manager/data/models/group_model.dart';
import 'package:academy_manager/data/models/student_model.dart';
import 'package:academy_manager/data/remote/group_firebase.dart';
import 'package:academy_manager/data/remote/student_firebase.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

part 'student_state.dart';

class StudentCubit extends Cubit<StudentState> {
  StudentCubit() : super(StudentInitial());
  StudentFirebase studentFirebase = StudentFirebase();
  GroupFirebase groupFirebase = GroupFirebase();

  Future<void> addStudent(
      {required StudentModel studentModel, required int groupStudent}) async {
    emit(AddStudentLoading());
    try {
      await studentFirebase.addStudent(studentModel: studentModel);
      await groupFirebase.updateGroupStudent(
          students: groupStudent + 1, groupId: studentModel.groupId);
      emit(AddStudentSuccess(SuccessMessage.addStudentSuccess));
    } catch (e) {
      emit(AddStudentFailure(ErrorMessage.addAllStudentsFailure));
    }
  }

  void getAllStudents() {
    try {
      List<StudentModel> allStudent = [];
      studentFirebase.getAllStudents().listen((event) {
        allStudent = event.docs.map((e) => e.data()).toList();
        emit(GetAllStudentsSuccess(
            SuccessMessage.getAllStudentsSuccess, allStudent));
      });
    } on Exception catch (e) {
      emit(GetAllStudentsFailure(ErrorMessage.getAllStudentsFailure));
    }
  }



  void getAllStudentsOfGroup({required GroupModel groupModel}) {

    try {
      studentFirebase
          .getAllStudentsOfGroup(groupModel: groupModel)
          .listen((event) {
        studentFirebase.matchesStudent.clear();
        studentFirebase.matchesStudent
            .addAll(event.docs.map((e) => e.data()).toList());
        emit(GetAllStudentsSuccess(SuccessMessage.getAllStudentsSuccess,
            studentFirebase.matchesStudent));
      });
    } on Exception catch (e) {
      emit(GetAllStudentsFailure(ErrorMessage.getAllStudentsFailure));
    }
  }

  Future<void> getStudentByInstructor({required String id}) async {
    try {
      StudentModel? studentModel =
          await studentFirebase.getStudentByInstructor(id: id);
      emit(GetStudentSuccess(SuccessMessage.getStudentSuccess, studentModel!));
    } catch (e) {
      emit(GetStudentFailure(ErrorMessage.getStudentFailure));
    }
  }

  Future<void> updateStudent({required StudentModel studentModel}) async {
    emit(UpdateStudentLoading());
    try {
      await studentFirebase.updateStudent(studentJson: studentModel.toJson());
      emit(UpdateStudentSuccess(SuccessMessage.updateStudentSuccess));
    } catch (e) {
      emit(UpdateStudentFailure(ErrorMessage.updateStudentFailure));
    }
  }

  Future<void> deleteStudent(
      {required StudentModel studentModel, required int groupStudent}) async {
    try {
      await studentFirebase.deleteStudent(studentModel: studentModel);
      await groupFirebase.updateGroupStudent(
          students: groupStudent - 1, groupId: studentModel.groupId);
      emit(DeleteStudentSuccess(SuccessMessage.deleteStudentSuccess));
    } catch (e) {
      emit(DeleteStudentFailure(ErrorMessage.deleteStudentFailure));
    }
  }

  Future<void> getStudent({required String id}) async {
    try {
      StudentModel? studentModel = await studentFirebase.getStudent(id: id);
      emit(GetStudentSuccess(SuccessMessage.getStudentSuccess, studentModel!));
    } catch (e) {
      emit(GetStudentFailure(ErrorMessage.getStudentFailure));
    }
  }
}
