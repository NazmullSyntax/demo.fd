import 'package:flutter/material.dart';
import 'package:desh_explorer/utils/responsive.dart';
import 'package:desh_explorer/models/place_model.dart';
import 'package:desh_explorer/utils/app_colors.dart';
import 'package:desh_explorer/utils/text_styles.dart';

class ActionButtons extends StatefulWidget {
  final Place place;

  const ActionButtons({
    super.key,
    required this.place,
  });

  @override
  State<ActionButtons> createState() => _ActionButtonsState();
}

class _ActionButtonsState extends State<ActionButtons>
    with SingleTickerProviderStateMixin {
  bool _isSaved = false;
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTapDown: (_) => _scaleController.forward(),
            onTapUp: (_) => _scaleController.reverse(),
            onTapCancel: () => _scaleController.reverse(),
            onTap: () {
              setState(() {
                _isSaved = !_isSaved;
              });
            },
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Container(
                height: 55.h,
                decoration: BoxDecoration(
                  color: _isSaved ? AppColors.favoriteRed : Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: _isSaved ? AppColors.favoriteRed : AppColors.border,
                    width: 1.5.w,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: _isSaved
                          ? AppColors.favoriteRed.withValues(alpha: 0.3)
                          : AppColors.shadow,
                      blurRadius: 8.r,
                      offset: Offset(0, 4.h),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _isSaved ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                      color: _isSaved ? Colors.white : AppColors.textPrimary,
                      size: 22.sp,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      _isSaved ? 'Saved' : 'Save for Later',
                      style: TextStyles.title2.copyWith(
                        color: _isSaved ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: GestureDetector(
            onTap: () {},
            child: Container(
              height: 55.h,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF1565C0),
                    Color(0xFF1E88E5),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryBlue.withValues(alpha: 0.3),
                    blurRadius: 8.r,
                    offset: Offset(0, 4.h),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.directions_rounded,
                    color: Colors.white,
                    size: 22.sp,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    'Get Directions',
                    style: TextStyles.title2.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}