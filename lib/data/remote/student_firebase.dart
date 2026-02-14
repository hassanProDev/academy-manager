import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/data/models/course_model.dart';
import 'package:academy_manager/data/models/group_model.dart';
import 'package:academy_manager/data/models/student_model.dart';
import 'package:academy_manager/utils/helper_methods.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class StudentFirebase {
  final studentRef = FirebaseFirestore.instance
      .collection(AppString.students)
      .withConverter<StudentModel>(
        fromFirestore: (snapshot, _) => StudentModel.fromJson(snapshot.data()!),
        toFirestore: (student, _) => student.toJson(),
      );

  TextEditingController firstName = TextEditingController();
  TextEditingController secondName = TextEditingController();
  TextEditingController thirdName = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController nationalId = TextEditingController();
  TextEditingController paid = TextEditingController();
  TextEditingController tasks = TextEditingController();
  TextEditingController attendanceCount = TextEditingController();

  TextEditingController search = TextEditingController();

  studentData(GroupModel groupModel, CourseModel courseModel) {
    courseModel.price != 0 ? paid.text = paid.text : paid.text = '0';
    return StudentModel(
      confirmedTasks: "",
      courseSession: groupModel.courseSession,
      startDate: DateTime(
        groupModel.startDate!.year,
        groupModel.startDate!.month,
        groupModel.startDate!.day,
        parseTimeOfDay(groupModel.startTime).hour,
        parseTimeOfDay(groupModel.startTime).minute,
      ),
      sessions: courseModel.sessionsCount,
      instructorId: groupModel.instructorId,
      firstName: firstName.text,
      secondName: secondName.text,
      thirdName: thirdName.text,
      phone: phone.text,
      nationalId: nationalId.text,
      registrationDate: DateTime.now(),
      signatureName: FirebaseAuth.instance.currentUser!.displayName,
      signatureId: FirebaseAuth.instance.currentUser!.uid,
      attendanceCount: 0,
      paid:
          courseModel.price == 0 ? courseModel.price : double.parse(paid.text),
      tasks: 0,
      groupId: groupModel.id!,
      price: courseModel.price,
      days: groupModel.daysOfWeek!,
      courseName: groupModel.name!,
      attendanceData: [],
    );
  }

  updateStudentData(StudentModel studentModel, CourseModel courseModel) {
    courseModel.price != 0 ? paid.text = paid.text : paid.text = '0';
    return StudentModel(
      courseSession: courseModel.sessionsCount,
      confirmedTasks: studentModel.confirmedTasks,
      lastAttendanceDate: studentModel.lastAttendanceDate,
      price: studentModel.price,
      days: studentModel.daysOfWeek!,
      daysOfWeek: studentModel.daysOfWeek,
      id: studentModel.id,
      sessions: courseModel.sessionsCount,
      instructorId: studentModel.instructorId,
      firstName: firstName.text != "" ? firstName.text : studentModel.firstName,
      secondName:
          secondName.text != "" ? secondName.text : studentModel.secondName,
      thirdName: thirdName.text != "" ? thirdName.text : studentModel.thirdName,
      phone: phone.text != "" ? phone.text : studentModel.phone,
      nationalId:
          nationalId.text != "" ? nationalId.text : studentModel.nationalId,
      registrationDate: DateTime.now(),
      signatureName: FirebaseAuth.instance.currentUser!.displayName,
      signatureId: FirebaseAuth.instance.currentUser!.uid,
      attendanceCount: int.parse(attendanceCount.text != ""
          ? attendanceCount.text
          : "${studentModel.attendanceCount}"),
      paid: double.parse(paid.text != "" ? paid.text : "${studentModel.paid}"),
      tasks: int.parse(tasks.text != "" ? tasks.text : "${studentModel.tasks}"),
      groupId: studentModel.groupId,
      startDate: studentModel.startDate,
      courseName: studentModel.courseName,
      attendanceData: [],
    );
  }

  Future<void> addStudent({required StudentModel studentModel}) async {
    final doc = studentRef.doc();
    studentModel.id = doc.id;
    await doc.set(studentModel);
  }

  Stream<QuerySnapshot<StudentModel>> getAllStudents() {
    return studentRef.orderBy(AppString.registrationDateKey).snapshots();
  }

  List<StudentModel> matchesStudent = [];

  List<StudentModel> getSuggestionStudent(String pattern) {
    matchesStudent.retainWhere((element) =>
        element.phone!.contains(pattern) ||
        element.nationalId!.contains(pattern) ||
        element.firstName!.toLowerCase().contains(pattern.toLowerCase()) ||
        "${element.firstName} ${element.secondName} ${element.thirdName}"
            .toLowerCase()
            .contains(pattern.toLowerCase()));
    return matchesStudent;
  }

  Stream<QuerySnapshot<StudentModel>> getAllStudentsOfGroup(
      {required GroupModel groupModel}) {
    return studentRef
        .where(AppString.groupId, isEqualTo: groupModel.id)
        .orderBy(AppString.registrationDateKey)
        .snapshots();
  }

  Future<StudentModel?> getStudentByInstructor({required String id}) async {
    StudentModel? studentModel;
    await studentRef
        .where(AppString.idKey, isEqualTo: id)
        .where(AppString.instructorId,
            isEqualTo: FirebaseAuth.instance.currentUser!.uid)
        .get()
        .then((value) {
      studentModel = value.docs.first.data();
    });
    return studentModel;
  }

  Future<StudentModel?> getStudent({required String id}) async {
    StudentModel? studentModel;
    await studentRef.doc(id).get().then((value) {
      studentModel = value.data();
    });
    return studentModel;
  }

  Future<void> updateStudent(
      {required Map<String, dynamic> studentJson}) async {
    await studentRef.doc(studentJson[AppString.idKey]).update(studentJson);
  }

  Future<void> deleteStudent({required StudentModel studentModel}) async {
    await studentRef.doc(studentModel.id).delete();
  }
}
