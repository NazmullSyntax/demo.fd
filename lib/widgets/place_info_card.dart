import 'package:flutter/material.dart';
import 'package:desh_explorer/utils/responsive.dart';
import 'package:desh_explorer/models/place_model.dart';
import 'package:desh_explorer/utils/app_colors.dart';
import 'package:desh_explorer/utils/text_styles.dart';

class PlaceInfoCard extends StatelessWidget {
  final Place place;

  const PlaceInfoCard({
    super.key,
    required this.place,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  place.name,
                  style: TextStyles.headline2,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  place.category,
                  style: TextStyles.subtitle2.copyWith(
                    color: AppColors.primaryBlue,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              Icon(
                Icons.location_on_rounded,
                size: 18.sp,
                color: Colors.grey[500],
              ),
              SizedBox(width: 4.w),
              Text(
                place.location,
                style: TextStyles.subtitle1,
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Row(
                children: [
                  Icon(
                    Icons.star_rounded,
                    size: 20.sp,
                    color: AppColors.ratingStar,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    place.rating.toString(),
                    style: TextStyles.title1.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    '(${place.reviewCount} Reviews)',
                    style: TextStyles.subtitle2,
                  ),
                ],
              ),
              SizedBox(width: 16.w),
              Container(
                width: 1.w,
                height: 16.h,
                color: AppColors.border,
              ),
              SizedBox(width: 16.w),
              Row(
                children: [
                  Icon(
                    Icons.near_me_rounded,
                    size: 18.sp,
                    color: Colors.grey[500],
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    place.distance,
                    style: TextStyles.subtitle2,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}