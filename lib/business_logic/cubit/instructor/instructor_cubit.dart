import 'dart:developer';

import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/errors_message.dart';
import 'package:academy_manager/core/success_message.dart';
import 'package:academy_manager/data/models/instructor_model.dart';
import 'package:academy_manager/data/remote/instructor_firebase.dart';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:meta/meta.dart';

part 'instructor_state.dart';

class InstructorCubit extends Cubit<InstructorState> {
  InstructorCubit() : super(InstructorInitial());
  InstructorFirebase instructorFirebase = InstructorFirebase();
  final instructorRef = FirebaseFirestore.instance
      .collection(AppString.instructors)
      .withConverter<InstructorModel>(
        fromFirestore: (snapshot, _) =>
            InstructorModel.fromJson(snapshot.data()!),
        toFirestore: (instructorModel, _) => instructorModel.toJson(),
      );

  Future<void> addInstructor({required InstructorModel instructorModel}) async {
    try {
      instructorFirebase.addInstructor(instructorModel: instructorModel);
    } on Exception catch (e) {
      log(e.toString());
    }
  }


  getInstructors() {
    List<InstructorModel> allInstructors = [];
    try {
      instructorFirebase.getInstructors().listen((event) {
        allInstructors = event.docs.map((e) => e.data()).toList();
        instructorFirebase.matchesInstructor.clear();
        instructorFirebase.matchesInstructor.addAll(allInstructors);
        emit(GetInstructorsSuccess(
            SuccessMessage.getAllInstructorsSuccess,
            matchesInstructor: instructorFirebase.matchesInstructor));
      });
    } catch (e) {
      emit(GetInstructorsFailure(ErrorMessage.getAllInstructorsFailure));
    }
  }


  Future<void> getInstructor({required String uid}) async {
    try {
      await instructorFirebase.getInstructor(uid: uid)
          .then((value) {
        emit(GetInstructorSuccess(
            SuccessMessage.getInstructorSuccess, value.docs.first.data()));
      });
    } catch (e) {
      emit(GetInstructorFailure(ErrorMessage.getInstructorFailure));
    }
  }

  Future<void> updateInstructor(
      {required InstructorModel instructorModel}) async {
    emit(UpdateInstructorLoading());
    try {
      await instructorFirebase.updateInstructor(
          instructorModel: instructorModel);
      emit(UpdateInstructorSuccess(SuccessMessage.updateInstructorSuccess));
    } catch (e) {
      emit(UpdateInstructorFailure(ErrorMessage.updateInstructorFailure));
    }
  }

  Future<void> deleteInstructor(
      {required InstructorModel instructorModel}) async {
    try {
      await instructorFirebase.deleteInstructor(
          instructorModel: instructorModel);
      emit(DeleteInstructorSuccess(SuccessMessage.deleteInstructorSuccess));
    } catch (e) {
      emit(DeleteInstructorFailure(ErrorMessage.deleteInstructorFailure));
    }
  }
}
