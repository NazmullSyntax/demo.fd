import 'package:flutter/material.dart';
import 'package:desh_explorer/utils/app_colors.dart';
import 'package:desh_explorer/utils/responsive.dart';
import 'package:desh_explorer/utils/text_styles.dart';

class StatsCard extends StatelessWidget {
  final int savedTrips;
  final int favorites;
  final int reviews;

  const StatsCard({
    super.key,
    required this.savedTrips,
    required this.favorites,
    required this.reviews,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(
            value: savedTrips,
            label: 'Saved Trips',
            icon: Icons.bookmark_rounded,
          ),
          Container(
            width: 1.w,
            height: 40.h,
            color: AppColors.border,
          ),
          _buildStatItem(
            value: favorites,
            label: 'Favorites',
            icon: Icons.favorite_rounded,
          ),
          Container(
            width: 1.w,
            height: 40.h,
            color: AppColors.border,
          ),
          _buildStatItem(
            value: reviews,
            label: 'Reviews',
            icon: Icons.star_rounded,
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required int value,
    required String label,
    required IconData icon,
  }) {
    return Column(
      children: [
        Text(
          value.toString(),
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryBlue,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Icon(
              icon,
              size: 14,
              color: AppColors.textSecondary,
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyles.caption,
            ),
          ],
        ),
      ],
    );
  }
}