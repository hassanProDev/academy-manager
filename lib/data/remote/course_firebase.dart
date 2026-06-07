import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/data/models/course_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class CourseFirebase {
  final courseRef = FirebaseFirestore.instance
      .collection(AppString.courses)
      .withConverter<CourseModel>(
        fromFirestore: (snapshot, _) => CourseModel.fromJson(snapshot.data()!),
        toFirestore: (courseModel, _) => courseModel.toJson(),
      );

  CourseModel? courseModel;

  TextEditingController courseName = TextEditingController();
  TextEditingController students = TextEditingController();
  TextEditingController sessions = TextEditingController();
  TextEditingController price = TextEditingController();

  CourseModel courseData(bool paid) {
    price.text = paid ? price.text : "0";
    return CourseModel(
        name: courseName.text,
        registrationDate: DateTime.now(),
        signatureName: FirebaseAuth.instance.currentUser!.displayName,
        signatureId: FirebaseAuth.instance.currentUser!.uid,
        studentCount: int.parse(students.text),
        sessionsCount: int.parse(sessions.text),
        price: double.parse(price.text));
  }

  CourseModel updateCourseData(CourseModel courseModel) {
    courseModel.name =
        courseName.text != "" ? courseName.text : courseModel.name;
    courseModel.registrationDate = DateTime.now();
    courseModel.signatureName = FirebaseAuth.instance.currentUser!.displayName;
    courseModel.signatureId = FirebaseAuth.instance.currentUser!.uid;
    courseModel.studentCount = students.text != ""
        ? int.parse(students.text)
        : courseModel.studentCount;
    courseModel.sessionsCount = sessions.text != ""
        ? int.parse(sessions.text)
        : courseModel.sessionsCount;
    courseModel.price =
        price.text != "" ? double.parse(price.text) : courseModel.price;
    return courseModel;
  }

  Future<void> addCourse({required CourseModel courseModel}) async {
    final doc = courseRef.doc();
    courseModel.id = doc.id;
    await doc.set(courseModel);
  }

  Stream<QuerySnapshot<CourseModel>> getAllCourses() {
    return courseRef.snapshots();
  }

  Future<void> updateCourse({required CourseModel courseModel}) async {
    await courseRef.doc(courseModel.id).update(courseModel.toJson());
  }

  Future<void> deleteCourse({required CourseModel courseModel}) async {
    await courseRef.doc(courseModel.id).delete();
  }
}
