import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

TimeOfDay parseTimeOfDay(String timeString) {
  List<String> parts = timeString.split(':');
  int hour = int.parse(parts[0]);
  int minute = int.parse(parts[1].split(' ')[0]);
  String period = parts[1].split(' ')[1];

  if (period.toLowerCase() == 'pm' && hour < 12) {
    hour += 12;
  } else if (period.toLowerCase() == 'am' && hour == 12) {
    hour = 0;
  }

  return TimeOfDay(hour: hour, minute: minute);
}

int countDaysLikeToDayLeft(DateTime startDate,String days) {
  int countLikeTodayLeft = 0;
  // Iterate through each date from start to end
  for (DateTime date = startDate; date.isBefore(DateTime.now()); date = date.add(Duration(days: 1))) {
    if (days.contains(date.weekday.toString())) {
      countLikeTodayLeft++;
    }
  }

  return countLikeTodayLeft;
}
bool isSameDate(DateTime dateTime2) {
  DateTime dateTime1=DateTime.now();
  return dateTime1.year == dateTime2.year &&
      dateTime1.month == dateTime2.month &&
      dateTime1.day == dateTime2.day;
}


shareCard(ScreenshotController previewContainer) async {
  String tempPath = await getPath();
  File file = await getImgFile(tempPath);
  previewContainer.capture().then((value) async {
    file.writeAsBytes(value!);
    await Share.shareXFiles([XFile(file.path)]);
  });
}

Future<String> getPath() async {
  return (await getTemporaryDirectory()).path;
}

File getImgFile(String tempPath) {
  return File('$tempPath/image.jpg');
}
String androidId = "";

Future<void> getDeviceId() async {
  if (Platform.isAndroid) {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    androidId = androidInfo.id;
    // print(androidId);
  }
}
Future<void> sendWhatsAppMessage() async {
  final phone = '201114898895'; // 👈 Egypt format (without +)

  final Uri url = Uri.parse("https://wa.me/$phone?text=Please confirm my device $androidId");

    await launchUrl(url);
  // } else {
  //   throw "Could not launch WhatsApp";
  // }
}