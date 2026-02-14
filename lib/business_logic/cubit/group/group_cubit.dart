import 'package:academy_manager/core/errors_message.dart';
import 'package:academy_manager/core/success_message.dart';
import 'package:academy_manager/data/models/course_model.dart';
import 'package:academy_manager/data/models/group_model.dart';
import 'package:academy_manager/data/models/instructor_model.dart';
import 'package:academy_manager/data/remote/group_firebase.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

part 'group_state.dart';

class GroupCubit extends Cubit<GroupState> {
  GroupCubit() : super(GroupInitial());
  GroupFirebase groupFirebase = GroupFirebase();

  Future<void> addGroup({required GroupModel groupModel}) async {
    emit(AddGroupLoading());
    try {
      groupFirebase.addGroup(groupModel: groupModel);
      emit(AddGroupSuccess(SuccessMessage.addGroupSuccess));
    } on Exception catch (e) {
      emit(AddGroupFailure(ErrorMessage.addGroupFailure));
    }
  }

  void getAllGroupsOfCourse({required CourseModel courseModel}) {
    List<GroupModel> allGroups = [];
    try {
      groupFirebase
          .getAllGroupsOfCourse(courseModel: courseModel)
          .listen((event) {
        allGroups = event.docs.map((e) => e.data()).toList();
        emit(
            GetAllGroupsSuccess(SuccessMessage.getAllGroupsSuccess, allGroups));
      });
    } on Exception catch (e) {
      emit(GetAllGroupsFailure(ErrorMessage.getAllGroupsFailure));
    }
  }

  void getAllGroupsOfInstructor({required InstructorModel instructorModel}) {
    List<GroupModel> allGroups = [];
    try {
      groupFirebase
          .getAllGroupsOfInstructor(instructorModel: instructorModel)
          .listen((event) {
        allGroups = event.docs.map((e) => e.data()).toList();
      });
      emit(GetAllGroupsSuccess(SuccessMessage.getAllGroupsSuccess, allGroups));
    } on Exception catch (e) {
      emit(GetAllGroupsFailure(ErrorMessage.getAllGroupsFailure));
    }
  }

  Future<void> updateGroupStudent(
      {required int students, required String groupId}) async {
    emit(UpdateGroupLoading());
    try {
      await groupFirebase.updateGroupStudent(students: students, groupId: groupId);
      emit(UpdateGroupSuccess(SuccessMessage.updateGroupSuccess));
    } catch (e) {
      emit(UpdateGroupFailure(ErrorMessage.updateGroupFailure));
    }
  }

  Future<void> updateGroupTasks(
      {required int tasks, required String groupId}) async {
    emit(UpdateGroupLoading());
    try {
      await groupFirebase.updateGroupTasks(tasks: tasks, groupId: groupId);
      emit(UpdateGroupSuccess(SuccessMessage.updateGroupSuccess));
    } catch (e) {
      emit(UpdateGroupFailure(ErrorMessage.updateGroupFailure));
    }
  }

  Future<void> updateGroup({required GroupModel groupModel}) async {
    emit(UpdateGroupLoading());
    try {
      await groupFirebase.updateGroup(groupModel: groupModel);
      emit(UpdateGroupSuccess(SuccessMessage.updateGroupSuccess));
    } catch (e) {
      emit(UpdateGroupFailure(ErrorMessage.updateGroupFailure));
    }
  }

  Future<void> deleteGroup({required GroupModel groupModel}) async {
    try {
      await groupFirebase.deleteGroup(groupModel: groupModel);
      emit(DeleteGroupSuccess(SuccessMessage.deleteGroupSuccess));
    } catch (e) {
      emit(DeleteGroupFailure(ErrorMessage.deleteGroupFailure));
    }
  }

  bool dropdownInstructorMenuVisibility = false;

  changeDropdownInstructorMenuVisibility(bool value) {
    dropdownInstructorMenuVisibility = value;
    emit(GroupInitial());
  }
}
