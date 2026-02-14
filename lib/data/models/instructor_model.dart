import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/data/models/parent_classes/person.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class InstructorModel extends Person {
  String? uid;
  final String email;
  final String password;
  String accountType;

  InstructorModel({
    super.id,
    super.signatureName,
    super.signatureId,
    this.uid,
    required this.accountType,
    required super.firstName,
    required super.secondName,
    required super.thirdName,
    required super.phone,
    required super.nationalId,
    required this.email,
    required this.password,
    required super.registrationDate,
  });

  InstructorModel.fromJson(Map<String, dynamic> json)
      : this(
          id: json[AppString.idKey],
          uid: json[AppString.uidKey],
          firstName: json[AppString.firstNameKey],
          secondName: json[AppString.secondNameKey],
          thirdName: json[AppString.thirdNameKey],
          email: json[AppString.email],
          password: json[AppString.password],
          registrationDate: (json[AppString.registrationDateKey] as Timestamp).toDate(),
          phone: json[AppString.phone],
          nationalId: json[AppString.nationalIdKey],
          accountType: json[AppString.accountType],
          signatureId: json[AppString.signatureId],
          signatureName: json[AppString.signatureName],
        );

  Map<String, dynamic> toJson() {
    return {
      AppString.idKey: id,
      AppString.uidKey: uid,
      AppString.firstNameKey: firstName,
      AppString.secondNameKey: secondName,
      AppString.thirdNameKey: thirdName,
      AppString.email: email,
      AppString.password: password,
      AppString.registrationDateKey: registrationDate,
      AppString.phone: phone,
      AppString.nationalIdKey: nationalId,
      AppString.accountType: accountType,
      AppString.signatureName: signatureName,
      AppString.signatureId: signatureId,
    };
  }
}
