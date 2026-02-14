
import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/data/models/parent_classes/activity_class.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CourseModel extends ActivityClass{

   int studentCount;
   int sessionsCount;
   num price;

   CourseModel({super.id,
    required super.name,
    required super.registrationDate,
    required super.signatureName,
    required super.signatureId,
    required this.studentCount,
    required this.sessionsCount,
    required this.price,
  });

  CourseModel.fromJson(Map<String, dynamic> json)
      : this(
          id: json[AppString.idKey],
          name: json[AppString.nameKey],
          studentCount: json[AppString.studentCountKey],
          sessionsCount: json[AppString.sessionsCountKey],
          price: json[AppString.priceKey],
          registrationDate:  (json[AppString.registrationDateKey] as Timestamp).toDate(),
          signatureName: json[AppString.signatureName],
          signatureId: json[AppString.signatureId],
        );

  Map<String, dynamic> toJson() {
    return {
      AppString.idKey: id,
      AppString.nameKey: name,
      AppString.studentCountKey: studentCount,
      AppString.sessionsCountKey: sessionsCount,
      AppString.priceKey: price,
      AppString.registrationDateKey: registrationDate,
      AppString.signatureName: signatureName,
      AppString.signatureId: signatureId,
    };
  }
}
