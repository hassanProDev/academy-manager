import 'package:academy_manager/core/color_manager.dart';
import 'package:flutter/material.dart';
class LoadingProgress extends StatelessWidget {
  const LoadingProgress({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * .7,
      alignment: Alignment.center,
      child:const CircularProgressIndicator(
        color: ColorManager.errorColor,
      ),
    );
  }
}
