import 'package:flutter/material.dart';
import 'package:desh_explorer/utils/responsive.dart';
import 'package:desh_explorer/models/place_model.dart';
import 'package:desh_explorer/widgets/place_hero_image.dart';
import 'package:desh_explorer/widgets/place_info_card.dart';
import 'package:desh_explorer/widgets/about_section.dart';
import 'package:desh_explorer/widgets/history_section.dart';
import 'package:desh_explorer/widgets/visitor_info_card.dart';
import 'package:desh_explorer/widgets/gallery_widget.dart';
import 'package:desh_explorer/widgets/safety_tips_card.dart';
import 'package:desh_explorer/widgets/action_buttons.dart';
import 'package:desh_explorer/utils/app_colors.dart';
import 'package:desh_explorer/utils/constants.dart';

class PlaceDetailsScreen extends StatefulWidget {
  final Place place;

  const PlaceDetailsScreen({
    super.key,
    required this.place,
  });

  @override
  State<PlaceDetailsScreen> createState() => _PlaceDetailsScreenState();
}

class _PlaceDetailsScreenState extends State<PlaceDetailsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverAppBar(
              expandedHeight: 320.h,
              floating: true,
              pinned: false,
              backgroundColor: Colors.transparent,
              elevation: 0,
              flexibleSpace: FlexibleSpaceBar(
                background: PlaceHeroImage(place: widget.place),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              sliver: SliverList(
                delegate: SliverChildListDelegate(
                  [
                    PlaceInfoCard(place: widget.place),
                    SizedBox(height: 24.h),
                    AboutSection(description: widget.place.description),
                    SizedBox(height: 24.h),
                    HistorySection(
                      historicalBackground: widget.place.historicalBackground,
                    ),
                    SizedBox(height: 24.h),
                    VisitorInfoCard(
                      visitorInfo: widget.place.visitorInfo,
                    ),
                    SizedBox(height: 24.h),
                    GalleryWidget(
                      galleryImages: widget.place.galleryImages,
                    ),
                    SizedBox(height: 24.h),
                    SafetyTipsCard(
                      safetyTips: widget.place.safetyTips,
                    ),
                    SizedBox(height: 24.h),
                    ActionButtons(place: widget.place),
                    SizedBox(height: 80.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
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
              selectedIndex: 1,
              onDestinationSelected: (index) {},
              height: 64.h,
              backgroundColor: Colors.transparent,
              elevation: 0,
              indicatorColor: AppColors.primaryBlue.withValues(alpha: 0.1),
              destinations: List.generate(
                AppConstants.navLabels.length,
                (index) => NavigationDestination(
                  icon: Icon(
                    AppConstants.navIcons[index],
                    size: 24.sp,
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
      ),
    );
  }
}