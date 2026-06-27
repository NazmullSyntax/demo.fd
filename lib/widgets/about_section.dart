import 'package:flutter/material.dart';
import 'package:desh_explorer/utils/responsive.dart';
import 'package:desh_explorer/utils/app_colors.dart';
import 'package:desh_explorer/utils/text_styles.dart';

class AboutSection extends StatelessWidget {
  final String description;

  const AboutSection({
    super.key,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'About This Place',
          style: TextStyles.headline3,
        ),
        SizedBox(height: 8.h),
        Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Text(
            description,
            style: TextStyles.body1,
          ),
        ),
      ],
    );
  }
}