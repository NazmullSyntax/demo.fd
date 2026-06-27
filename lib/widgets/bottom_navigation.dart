import 'package:flutter/material.dart';
import 'package:desh_explorer/utils/responsive.dart';
import 'package:desh_explorer/utils/app_colors.dart';
import 'package:desh_explorer/utils/constants.dart';

class BottomNavigation extends StatelessWidget {
  final int selectedIndex;
  final Function(int)? onTap;

  const BottomNavigation({
    super.key,
    required this.selectedIndex,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20.r),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 16.r,
            offset: Offset(0, -4.h),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
          child: NavigationBar(
            selectedIndex: selectedIndex,
            onDestinationSelected: onTap ?? (index) {},
            height: 64.h,
            backgroundColor: Colors.transparent,
            elevation: 0,
            indicatorColor: AppColors.primaryBlue.withValues(alpha: 0.1),
            destinations: List.generate(
              AppConstants.navLabels.length,
              (index) => NavigationDestination(
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: Icon(
                    AppConstants.navIcons[index],
                    key: ValueKey(selectedIndex == index),
                    size: 24.sp,
                  ),
                ),
                label: AppConstants.navLabels[index],
                selectedIcon: Icon(
                  AppConstants.navIcons[index],
                  size: 24.sp,
                  color: AppColors.primaryBlue,
                ),
              ),
            ),
            labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
          ),
        ),
      ),
    );
  }
}