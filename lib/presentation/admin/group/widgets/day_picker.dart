import 'package:academy_manager/core/color_manager.dart';
import 'package:day_picker/day_picker.dart';
import 'package:flutter/material.dart';

class DayPicker extends StatelessWidget {
  void Function(List<String>) onSelect;
  DayPicker({required this.onSelect});
  List<DayInWeek> _days = [
    DayInWeek(
      "Sun", dayKey: "7",
    ),
    DayInWeek(
      "Mon", dayKey: '1',
    ),
    DayInWeek(
        "Tue",
        dayKey: '2'
    ),
    DayInWeek(
      "Wed", dayKey: '3',
    ),
    DayInWeek(
      "Thu", dayKey: '4',
    ),
    DayInWeek(
      "Fri", dayKey: '5',
    ),
    DayInWeek(
      "Sat", dayKey: '6',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SelectWeekDays(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          days: _days,
          border: false,
          boxDecoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30.0),
            gradient:const LinearGradient(
              begin: Alignment.topLeft,
              colors: [ColorManager.primaryColor, ColorManager.orangeColor],
              tileMode:
              TileMode.repeated, // repeats the gradient over the canvas
            ),
          ),
          onSelect: onSelect,
        ),
      ),
    );
  }
}
