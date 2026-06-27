import 'package:flutter/material.dart';
import 'package:desh_explorer/utils/responsive.dart';
import 'package:desh_explorer/models/place_model.dart';
import 'package:desh_explorer/utils/app_colors.dart';

class PlaceHeroImage extends StatefulWidget {
  final Place place;

  const PlaceHeroImage({
    super.key,
    required this.place,
  });

  @override
  State<PlaceHeroImage> createState() => _PlaceHeroImageState();
}

class _PlaceHeroImageState extends State<PlaceHeroImage>
    with SingleTickerProviderStateMixin {
  bool _isFavorite = false;
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.9).animate(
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
    return Stack(
      fit: StackFit.expand,
      children: [
        Hero(
          tag: 'place_${widget.place.id}',
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(24.r),
              ),
              image: DecorationImage(
                image: AssetImage(widget.place.imageUrl),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(24.r),
                ),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.3),
                  ],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: 40.h,
          left: 20.w,
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 44.w,
              height: 44.h,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.shadow,
                    blurRadius: 8.r,
                  ),
                ],
              ),
              child: Icon(
                Icons.arrow_back_rounded,
                size: 22.sp,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ),
        Positioned(
          top: 40.h,
          right: 20.w,
          child: GestureDetector(
            onTapDown: (_) => _scaleController.forward(),
            onTapUp: (_) => _scaleController.reverse(),
            onTapCancel: () => _scaleController.reverse(),
            onTap: () {
              setState(() {
                _isFavorite = !_isFavorite;
              });
            },
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Container(
                width: 44.w,
                height: 44.h,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.shadow,
                      blurRadius: 8.r,
                    ),
                  ],
                ),
                child: Icon(
                  _isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  color: _isFavorite ? AppColors.favoriteRed : AppColors.textPrimary,
                  size: 22.sp,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}