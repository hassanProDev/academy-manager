import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/data/models/instructor_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class InstructorFirebase {
  final instructorRef = FirebaseFirestore.instance
      .collection(AppString.instructors)
      .withConverter<InstructorModel>(
        fromFirestore: (snapshot, _) =>
            InstructorModel.fromJson(snapshot.data()!),
        toFirestore: (instructorModel, _) => instructorModel.toJson(),
      );

  Future<void> addInstructor({required InstructorModel instructorModel}) async {
    final doc = instructorRef.doc();
    instructorModel.id = doc.id;
    await doc.set(instructorModel);
  }

  List<InstructorModel> matchesInstructor = [];

  Stream<QuerySnapshot<InstructorModel>> getInstructors() {
    return instructorRef.snapshots();
  }

  List<InstructorModel> getSuggestionInstructor(String pattern) {
    matchesInstructor.retainWhere((element) =>
        element.phone!.contains(pattern) ||
        element.nationalId!.contains(pattern) ||
        element.firstName!.toLowerCase().contains(pattern.toLowerCase()) ||
        "${element.firstName} ${element.secondName} ${element.thirdName}"
            .toLowerCase()
            .contains(pattern.toLowerCase()));
    return matchesInstructor;
  }

  Future<QuerySnapshot<InstructorModel>> getInstructor({required String uid}) async {
    return await instructorRef.where(AppString.uidKey, isEqualTo: uid).get();
  }

  Future<void> updateInstructor(
      {required InstructorModel instructorModel}) async {
    await instructorRef.doc().update(instructorModel.toJson());
  }

  Future<void> deleteInstructor(
      {required InstructorModel instructorModel}) async {
    await instructorRef.doc(instructorModel.id).delete();
  }
}
