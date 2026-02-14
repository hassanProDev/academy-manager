import 'package:academy_manager/core/app_string.dart';
import 'package:academy_manager/core/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class CustomBottomNav extends StatelessWidget {
  int selectedIndex;
  final double? iconSize;
  final double? textSize;
  final Color? rippleColor;
  final Color? hoverColor;
  final Color? activeColor;
  final Color? tabBackgroundColor;
  final Color? color;
  final double? gap;
  final Duration? duration;
  final EdgeInsetsGeometry? padding;
  final void Function(int)? onTapChanged;

   CustomBottomNav({
    super.key,
    this.iconSize,
    this.textSize,
    this.onTapChanged,
    this.color,
    this.activeColor,
    this.duration,
    this.gap,
    this.hoverColor,
    this.padding,
    this.rippleColor,
    this.tabBackgroundColor,
    this.selectedIndex=0
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            blurRadius: 20,
            color: Colors.black.withOpacity(.1),
          )
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 8),
          child: GNav(
              rippleColor:rippleColor?? Colors.grey[300]!,
              hoverColor:hoverColor?? Colors.grey[100]!,
              gap: gap??8,
              activeColor:activeColor?? ColorManager.blueColor,
              iconSize: iconSize ?? 28,
              padding: padding??const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              duration:duration??const Duration(milliseconds: 400),
              tabBackgroundColor:tabBackgroundColor?? Colors.grey[100]!,
              color:color?? Colors.black,
              selectedIndex: selectedIndex,
              tabs:  [
                GButton(
                  icon: Icons.settings,
                  text: AppString.setting,
                  textSize: textSize,
                ),GButton(
                  icon: Icons.pending_actions,
                  text: AppString.process,
                  textSize: textSize,
                ),
                GButton(
                  icon: Icons.home,
                  text: AppString.home,
                  textSize: textSize,
                ),
              ],
              onTabChange: onTapChanged),
        ),
      ),
    );
  }
}
