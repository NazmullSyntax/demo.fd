import 'package:flutter/material.dart';
import 'package:desh_explorer/utils/responsive.dart';
import 'package:desh_explorer/models/user_model.dart';
import 'package:desh_explorer/utils/app_colors.dart';
import 'package:desh_explorer/utils/text_styles.dart';

class ProfileHeader extends StatelessWidget {
  final UserModel user;
  final Animation<double> scaleAnimation;
  final VoidCallback onEditProfile;

  const ProfileHeader({
    super.key,
    required this.user,
    required this.scaleAnimation,
    required this.onEditProfile,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 16.h),
        ScaleTransition(
          scale: scaleAnimation,
          child: Container(
            width: 120.w,
            height: 120.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.primaryBlue,
                width: 4.w,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryBlue.withValues(alpha: 0.2),
                  blurRadius: 16.r,
                  offset: Offset(0, 8.h),
                ),
              ],
              image: user.profileImageUrl.isNotEmpty
                  ? DecorationImage(
                      image: NetworkImage(user.profileImageUrl),
                      fit: BoxFit.cover,
                    )
                  : DecorationImage(
                      image: const AssetImage('assets/images/profile.jpg'),
                      fit: BoxFit.cover,
                    ),
            ),
          ),
        ),
        SizedBox(height: 16.h),
        Text(
          user.name,
          style: TextStyles.headline2,
        ),
        SizedBox(height: 4.h),
        Text(
          user.email,
          style: TextStyles.subtitle1,
        ),
        SizedBox(height: 16.h),
        SizedBox(
          width: 150.w,
          height: 44.h,
          child: ElevatedButton(
            onPressed: onEditProfile,
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              elevation: 2,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.edit_rounded,
                  size: 18.sp,
                  color: Colors.white,
                ),
                SizedBox(width: 8.w),
                Text(
                  'Edit Profile',
                  style: TextStyles.buttonText,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}