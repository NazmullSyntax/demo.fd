import 'package:flutter/material.dart';
import 'package:desh_explorer/utils/responsive.dart';
import 'package:provider/provider.dart';
import 'package:desh_explorer/widgets/app_bar_widget.dart';
import 'package:desh_explorer/widgets/search_bar_widget.dart';
import 'package:desh_explorer/widgets/category_chip.dart';
import 'package:desh_explorer/widgets/destination_card.dart';
import 'package:desh_explorer/widgets/travel_tip_card.dart';
import 'package:desh_explorer/widgets/recommended_card.dart';
import 'package:desh_explorer/widgets/bottom_navigation.dart';
import 'package:desh_explorer/providers/destination_provider.dart';
import 'package:desh_explorer/utils/app_colors.dart';
import 'package:desh_explorer/utils/text_styles.dart';
import 'package:desh_explorer/utils/constants.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  int _selectedIndex = 0;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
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
    final destinationProvider = Provider.of<DestinationProvider>(context);
    
    return Scaffold(
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.only(bottom: 80.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppBarWidget(),
                SizedBox(height: 8.h),
                const SearchBarWidget(),
                SizedBox(height: 24.h),
                _buildCategorySection(),
                SizedBox(height: 24.h),
                _buildPopularDestinations(destinationProvider),
                SizedBox(height: 24.h),
                const TravelTipCard(),
                SizedBox(height: 24.h),
                _buildRecommendedSection(destinationProvider),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigation(
        selectedIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }

  Widget _buildCategorySection() {
    return SizedBox(
      height: 44.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        physics: const BouncingScrollPhysics(),
        itemCount: AppConstants.categories.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(right: 12.w),
            child: CategoryChip(
              label: AppConstants.categories[index],
              isSelected: index == 0,
            ),
          );
        },
      ),
    );
  }

  Widget _buildPopularDestinations(DestinationProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Popular Destinations',
                style: TextStyles.headline2,
              ),
              TextButton(
                onPressed: () {
                  // Navigate to all destinations
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  'View All',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryBlue,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12.h),
        if (provider.isLoading)
          _buildShimmerLoading()
        else if (provider.popularDestinations.isEmpty)
          _buildEmptyState()
        else
          SizedBox(
            height: 280.h,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.only(left: 20.w, right: 12.w),
              physics: const BouncingScrollPhysics(),
              itemCount: provider.popularDestinations.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(right: 12.w),
                  child: DestinationCard(
                    destination: provider.popularDestinations[index],
                  ),
                );
              },
            ),
          ),
      ],
    );
  }

  Widget _buildRecommendedSection(DestinationProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Text(
            'Recommended for You',
            style: TextStyles.headline2,
          ),
        ),
        SizedBox(height: 12.h),
        if (provider.isLoading)
          _buildShimmerLoading()
        else if (provider.recommendedDestinations.isEmpty)
          _buildEmptyState()
        else
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            itemCount: provider.recommendedDestinations.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(bottom: 16.h),
                child: RecommendedCard(
                  destination: provider.recommendedDestinations[index],
                ),
              );
            },
          ),
      ],
    );
  }

  Widget _buildShimmerLoading() {
    return Container(
      height: 200.h,
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      height: 200.h,
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.travel_explore,
            size: 48.sp,
            color: Colors.grey[400],
          ),
          SizedBox(height: 8.h),
          Text(
            'No destinations found',
            style: TextStyles.subtitle1,
          ),
        ],
      ),
    );
  }
}

// Add categories to constants
extension AppConstantsExtension on AppConstants {
  static const List<String> categories = [
    '🏔 Mountains',
    '🏖 Beaches',
    '🏛 Heritage',
    '🚵 Adventure',
  ];
}