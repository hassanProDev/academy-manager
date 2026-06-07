import 'package:academy_manager/core/app_string.dart';

class AppSecModel {
  String client;
  String deviceId;
  bool access;

  AppSecModel({
    required this.access,
    required this.client,
    required this.deviceId,
  });

  AppSecModel.fromJson(Map json)
    : this(
        access: json[AppString.access],
        client: AppString.client,
        deviceId: AppString.deviceId,
      );
  Map<String,dynamic> toJson(){
    return {
      AppString.access:access,
      AppString.client:client,
      AppString.deviceId:deviceId
    };
  }
}
