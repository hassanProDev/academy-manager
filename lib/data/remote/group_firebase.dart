import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/data/models/course_model.dart';
import 'package:academy_manager/data/models/group_model.dart';
import 'package:academy_manager/data/models/instructor_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class GroupFirebase {
  final groupRef =
      FirebaseFirestore.instance.collection(AppString.groups).withConverter(
            fromFirestore: (snapshot, _) => GroupModel.fromJson(
              snapshot.data()!,
            ),
            toFirestore: (groupModel, _) => groupModel.toJson(),
          );

  TextEditingController days = TextEditingController();
  TextEditingController instructor = TextEditingController();
  TextEditingController instructorId = TextEditingController();
  TextEditingController period = TextEditingController();
  TextEditingController startTime = TextEditingController();
  TextEditingController startDateText = TextEditingController();
  TextEditingController courseName = TextEditingController();
  TextEditingController courseId = TextEditingController();
  DateTime? startDate;

  clearGroupData() {
    days.clear();
    instructorId.clear();
    instructor.clear();
    period.clear();
    startDate = null;
    startTime.clear();
    startDateText.clear();
    courseId.clear();
    courseName.clear();
  }

  groupData(CourseModel courseModel) {
    return GroupModel(
      courseSession: courseModel.sessionsCount,
      name: courseModel.name,
      days: days.text,
      startTime: startTime.text,
      instructor: instructor.text,
      period: period.text,
      startDate: startDate,
      registrationDate: DateTime.now(),
      signatureId: FirebaseAuth.instance.currentUser?.uid,
      signatureName: FirebaseAuth.instance.currentUser?.displayName,
      courseId: courseModel.id!,
      instructorId: instructorId.text,
      complete: false,
      students: 0,
      tasks: 0,
    );
  }

  updateGroupData(GroupModel groupModel) {
    groupModel.days = days.text != "" ? days.text : groupModel.days;
    groupModel.startTime =
        startTime.text != "" ? startTime.text : groupModel.startTime;
    groupModel.instructor =
        instructor.text != "" ? instructor.text : groupModel.instructor;
    groupModel.period = period.text != "" ? period.text : groupModel.period;
    groupModel.startDate = startDate != null ? startDate : groupModel.startDate;
    groupModel.registrationDate = DateTime.now();
    groupModel.signatureId = FirebaseAuth.instance.currentUser?.uid;
    groupModel.signatureName = FirebaseAuth.instance.currentUser?.displayName;
    groupModel.instructorId =
        instructorId.text != "" ? instructorId.text : groupModel.instructorId;
    return groupModel;
  }

  Future<void> addGroup({required GroupModel groupModel}) async {
    final doc = groupRef.doc();
    groupModel.id = doc.id;
    await doc.set(groupModel);
  }

  Stream<QuerySnapshot<GroupModel>> getAllGroupsOfCourse(
      {required CourseModel courseModel}) {
    return groupRef
        .where(AppString.courseId, isEqualTo: courseModel.id)
        .orderBy(AppString.registrationDateKey)
        .snapshots();
  }

  Stream<QuerySnapshot<GroupModel>> getAllGroupsOfInstructor(
      {required InstructorModel instructorModel}) {
    return groupRef
        .where(AppString.instructorId, isEqualTo: instructorModel.id)
        .orderBy(AppString.registrationDateKey)
        .snapshots();
  }

  Future<void> updateGroupStudent(
      {required int students, required String groupId}) async {
    groupRef.doc(groupId).update({AppString.students: students});
  }

  Future<void> updateGroupTasks(
      {required int tasks, required String groupId}) async {
    groupRef.doc(groupId).update({AppString.tasks: tasks});
  }

  Future<void> updateGroup({required GroupModel groupModel}) async {
    groupRef.doc(groupModel.id).update(groupModel.toJson());
  }

  Future<void> deleteGroup({required GroupModel groupModel}) async {
    await groupRef.doc(groupModel.id).delete();
  }
}
