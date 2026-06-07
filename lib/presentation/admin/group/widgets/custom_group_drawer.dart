import 'package:academy_manager/core/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class CustomGroupDrawer extends StatelessWidget {
  final List<Widget> children;
  const CustomGroupDrawer({super.key,required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorManager.skyColor,
        borderRadius: BorderRadius.only(topRight: Radius.circular(15.w)),
      ),
      child: Column(mainAxisAlignment: MainAxisAlignment.center,
        children: children,),
    );
  }
}
