import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/data/models/app_sec_model.dart';
import 'package:academy_manager/utils/helper_methods.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AppSecFirebase {
  final appSec = FirebaseFirestore.instance
      .collection("Secure")
      .withConverter<AppSecModel>(
        fromFirestore: (snapshot, _) => AppSecModel.fromJson(snapshot.data()!),
        toFirestore: (appSec, _) => appSec.toJson(),
      );

  bool access = false;

  Future<void> addDevice() async {
    print("poooooor");
    var devices = await appSec
        .where(AppString.deviceId, isEqualTo: androidId)
        .get();
    if (devices.docs.isNotEmpty) {
      access = devices.docs.first.data().access;
      print("the access : $access");

      return;
    }
    await appSec.doc().set(
      AppSecModel(access: false, client: "client", deviceId: androidId),
    );
    await sendWhatsAppMessage();
    access = false;

    print("the access : $access");
  }

  AppSecModel? fetchDevice() {
    late AppSecModel sec;
    appSec
        .limit(1)
        .where(AppString.deviceId, isEqualTo: androidId)
        .snapshots()
        .listen((v) {
          sec = v.docs.map((e) => e.data()).first;
        });

    return sec;
  }
}
