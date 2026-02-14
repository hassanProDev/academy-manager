import 'package:academy_manager/core/color_manager.dart';
import 'package:flutter/material.dart';

showSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: ColorManager.primaryColor,
      content: Text(message),
    ),
  );
}
