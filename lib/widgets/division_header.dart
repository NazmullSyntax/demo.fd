import 'package:flutter/material.dart';
import 'package:desh_explorer/utils/responsive.dart';
import 'package:desh_explorer/utils/app_colors.dart';
import 'package:desh_explorer/utils/text_styles.dart';

class DivisionHeader extends StatelessWidget {
  final String division;

  const DivisionHeader({
    super.key,
    required this.division,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20.w,
        right: 20.w,
        top: 16.h,
        bottom: 12.h,
      ),
      child: Row(
        children: [
          Container(
            width: 4.w,
            height: 20.h,
            decoration: BoxDecoration(
              color: AppColors.primaryBlue,
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          SizedBox(width: 12.w),
          Text(
            '$division Division',
            style: TextStyles.headline3.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          const Spacer(),
          Text(
            '${_getDistrictCount(division)} Districts',
            style: TextStyles.caption.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  int _getDistrictCount(String division) {
    switch (division) {
      case 'Dhaka':
        return 13;
      case 'Chittagong':
        return 11;
      case 'Sylhet':
        return 4;
      case 'Khulna':
        return 10;
      case 'Rajshahi':
        return 8;
      case 'Barishal':
        return 6;
      case 'Rangpur':
        return 8;
      case 'Mymensingh':
        return 4;
      default:
        return 0;
    }
  }
}