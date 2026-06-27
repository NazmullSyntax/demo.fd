import 'package:flutter/material.dart';
import 'package:desh_explorer/utils/responsive.dart';
import 'package:desh_explorer/models/district_model.dart';
import 'package:desh_explorer/widgets/district_card.dart';
import 'package:desh_explorer/widgets/search_bar_widget.dart';
import 'package:desh_explorer/widgets/division_header.dart';
import 'package:desh_explorer/widgets/empty_search_state.dart';
import 'package:desh_explorer/widgets/bottom_navigation.dart';
import 'package:desh_explorer/utils/app_colors.dart';
import 'package:desh_explorer/utils/text_styles.dart';

class DistrictExplorerScreen extends StatefulWidget {
  const DistrictExplorerScreen({super.key});

  @override
  State<DistrictExplorerScreen> createState() => _DistrictExplorerScreenState();
}

class _DistrictExplorerScreenState extends State<DistrictExplorerScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  String _searchQuery = '';
  String _selectedFilter = 'All';
  final List<String> _filters = ['Popular', 'Most Visited', 'All', 'Newest'];

  List<District> _filteredDistricts = [];
  Map<String, List<District>> _groupedDistricts = {};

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
    _filteredDistricts = District.getAllDistricts();
    _groupedDistricts = _groupDistricts(_filteredDistricts);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Map<String, List<District>> _groupDistricts(List<District> districts) {
    final Map<String, List<District>> grouped = {};
    for (var division in District.getDivisions()) {
      final filtered = districts
          .where((district) => district.division == division)
          .toList();
      if (filtered.isNotEmpty) {
        grouped[division] = filtered;
      }
    }
    return grouped;
  }

  void _filterDistricts(String query) {
    setState(() {
      _searchQuery = query;
      _applyFilters();
    });
  }

  void _applyFilters() {
    var filtered = District.getAllDistricts();

    // Apply search
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((district) {
        final searchLower = _searchQuery.toLowerCase();
        return district.name.toLowerCase().contains(searchLower) ||
            district.division.toLowerCase().contains(searchLower);
      }).toList();
    }

    // Apply category filter
    switch (_selectedFilter) {
      case 'Popular':
        filtered = filtered.where((d) => d.isPopular).toList();
        break;
      case 'Most Visited':
        filtered = filtered.where((d) => d.isMostVisited).toList();
        break;
      case 'Newest':
        filtered.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      default:
        break;
    }

    setState(() {
      _filteredDistricts = filtered;
      _groupedDistricts = _groupDistricts(_filteredDistricts);
    });
  }

  void _clearSearch() {
    setState(() {
      _searchQuery = '';
      _applyFilters();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                expandedHeight: 120.h,
                floating: true,
                pinned: true,
                backgroundColor: Colors.white,
                elevation: 0,
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'All Districts',
                      style: TextStyles.headline2,
                    ),
                    Text(
                      '${_filteredDistricts.length} Districts Found',
                      style: TextStyles.subtitle1,
                    ),
                  ],
                ),
                actions: [
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.filter_list_rounded,
                      color: AppColors.primaryBlue,
                      size: 24.sp,
                    ),
                  ),
                ],
                bottom: PreferredSize(
                  preferredSize: Size.fromHeight(80.h),
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: 20.w,
                      right: 20.w,
                      bottom: 12.h,
                    ),
                    child: SearchBarWidget(
                      onSearch: _filterDistricts,
                      onClear: _clearSearch,
                    ),
                  ),
                ),
              ),
              SliverPersistentHeader(
                delegate: _FilterChipsDelegate(
                  filters: _filters,
                  selectedFilter: _selectedFilter,
                  onFilterSelected: (filter) {
                    setState(() {
                      _selectedFilter = filter;
                      _applyFilters();
                    });
                  },
                ),
                floating: true,
                pinned: true,
              ),
            ];
          },
          body: _buildContent(),
        ),
      ),
      bottomNavigationBar: const BottomNavigation(selectedIndex: 1),
    );
  }

  Widget _buildContent() {
    if (_filteredDistricts.isEmpty) {
      return const EmptySearchState();
    }

    return ListView.builder(
      padding: EdgeInsets.only(bottom: 16.h),
      physics: const BouncingScrollPhysics(),
      itemCount: _groupedDistricts.keys.length,
      itemBuilder: (context, index) {
        final division = _groupedDistricts.keys.elementAt(index);
        final districts = _groupedDistricts[division]!;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DivisionHeader(division: division),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              itemCount: districts.length,
              itemBuilder: (context, districtIndex) {
                final district = districts[districtIndex];
                return Padding(
                  padding: EdgeInsets.only(bottom: 12.h),
                  child: DistrictCard(district: district),
                );
              },
            ),
            if (index < _groupedDistricts.keys.length - 1)
              SizedBox(height: 8.h),
          ],
        );
      },
    );
  }
}

class _FilterChipsDelegate extends SliverPersistentHeaderDelegate {
  final List<String> filters;
  final String selectedFilter;
  final Function(String) onFilterSelected;

  _FilterChipsDelegate({
    required this.filters,
    required this.selectedFilter,
    required this.onFilterSelected,
  });

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        physics: const BouncingScrollPhysics(),
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final filter = filters[index];
          return Padding(
            padding: EdgeInsets.only(right: 12.w),
            child: ChoiceChip(
              label: Text(filter),
              selected: selectedFilter == filter,
              onSelected: (_) => onFilterSelected(filter),
              selectedColor: AppColors.primaryBlue,
              labelStyle: TextStyle(
                color: selectedFilter == filter ? Colors.white : AppColors.textSecondary,
                fontWeight: FontWeight.w600,
              ),
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30.r),
                side: BorderSide(color: AppColors.border),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  double get maxExtent => 56.h;

  @override
  double get minExtent => 56.h;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return true;
  }
}