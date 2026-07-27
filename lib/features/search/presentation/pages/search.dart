import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/core/widgets/app_back_button.dart';
import 'package:doctorhub_app/core/widgets/app_search_bar.dart';
import 'package:doctorhub_app/core/widgets/app_selectable_chip.dart';
import 'package:doctorhub_app/features/home/data/home_mock_data.dart';
import 'package:doctorhub_app/features/home/data/models/doctor_model.dart';
import 'package:doctorhub_app/features/home/presentation/widgets/doctor_card.dart';
import 'package:doctorhub_app/features/home/presentation/widgets/sort_bottom_sheet.dart';
import 'package:doctorhub_app/features/search/data/search_mock_data.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Full-featured Search screen with recent search history, instant text search,
/// speciality category chips, filter bottom sheet, and doctor result list.
class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  late final TextEditingController _searchController;
  final List<String> _recentSearches = List.from(
    SearchMockData.defaultRecentSearches,
  );
  final List<DoctorModel> _allDoctors = HomeMockData.doctors;

  late List<DoctorModel> _filteredDoctors;
  String _searchQuery = '';
  String _selectedSpeciality = 'All';
  int _selectedRating = 0;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _filteredDoctors = List.from(_allDoctors);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
      _applyFilters();
    });
  }

  void _selectRecentSearch(String term) {
    _searchController.text = term;
    _searchController.selection = TextSelection.fromPosition(
      TextPosition(offset: term.length),
    );
    _onSearchChanged(term);
  }

  void _removeRecentSearch(int index) {
    setState(() {
      _recentSearches.removeAt(index);
    });
  }

  void _clearAllHistory() {
    setState(() {
      _recentSearches.clear();
    });
  }

  void _onSpecialitySelected(String speciality) {
    setState(() {
      _selectedSpeciality = speciality;
      _applyFilters();
    });
  }

  void _applyFilters() {
    _filteredDoctors = _allDoctors.where((doctor) {
      final matchesQuery =
          _searchQuery.isEmpty ||
          doctor.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          doctor.speciality.toLowerCase().contains(
            _searchQuery.toLowerCase(),
          ) ||
          doctor.hospital.toLowerCase().contains(_searchQuery.toLowerCase());

      final matchesSpeciality =
          _selectedSpeciality == 'All' ||
          doctor.speciality.toLowerCase() == _selectedSpeciality.toLowerCase();

      final matchesRating =
          _selectedRating == 0 || doctor.rating >= _selectedRating;

      return matchesQuery && matchesSpeciality && matchesRating;
    }).toList();
  }

  void _openSortSheet() {
    SortBottomSheet.show(
      context: context,
      initialSpeciality: _selectedSpeciality,
      initialRating: _selectedRating,
      onApply: (selectedSpeciality, selectedRating) {
        setState(() {
          _selectedSpeciality = selectedSpeciality;
          _selectedRating = selectedRating;
          _applyFilters();
        });
      },
    );
  }

  bool get _isSearching =>
      _searchQuery.isNotEmpty ||
      _selectedSpeciality != 'All' ||
      _selectedRating != 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBackgroundColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: AppBackButton(
            onTap: () {
              if (Navigator.of(context).canPop()) {
                Navigator.of(context).pop();
              }
            },
          ),
        ),
        title: Text(
          'Search',
          style: TextStyles.font24BlackBold.copyWith(fontSize: 18.sp),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Search Input & Filter Row ─────────────────────────────────
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
              child: Row(
                children: [
                  Expanded(
                    child: AppSearchBar(
                      controller: _searchController,
                      onChanged: _onSearchChanged,
                    ),
                  ),
                  SizedBox(width: AppSpacing.s12),
                  GestureDetector(
                    onTap: _openSortSheet,
                    child: Container(
                      width: 48.r,
                      height: 48.r,
                      decoration: BoxDecoration(
                        color: AppColors.inputFillColor,
                        borderRadius: AppRadius.border16,
                        border: Border.all(color: AppColors.inputBorderColor),
                      ),
                      child: Icon(
                        CupertinoIcons.slider_horizontal_3,
                        size: 20.r,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ── Body Switch: Recent Searches VS Search Results ───────────
            Expanded(
              child: _isSearching
                  ? _SearchResultsContent(
                      doctors: _filteredDoctors,
                      selectedSpeciality: _selectedSpeciality,
                      onSpecialitySelected: _onSpecialitySelected,
                    )
                  : _RecentSearchesContent(
                      recentSearches: _recentSearches,
                      onSelectSearch: _selectRecentSearch,
                      onRemoveSearch: _removeRecentSearch,
                      onClearAll: _clearAllHistory,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Sub-widget: Recent Searches View ─────────────────────────────────────────

class _RecentSearchesContent extends StatelessWidget {
  const _RecentSearchesContent({
    required this.recentSearches,
    required this.onSelectSearch,
    required this.onRemoveSearch,
    required this.onClearAll,
  });

  final List<String> recentSearches;
  final ValueChanged<String> onSelectSearch;
  final ValueChanged<int> onRemoveSearch;
  final VoidCallback onClearAll;

  @override
  Widget build(BuildContext context) {
    if (recentSearches.isEmpty) {
      return Center(
        child: Text('No recent searches', style: TextStyles.font14GrayRegular),
      );
    }

    return ListView(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
      physics: const BouncingScrollPhysics(),
      children: [
        // Title Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Recent Search',
              style: GoogleFonts.inter(
                fontSize: 15.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            GestureDetector(
              onTap: onClearAll,
              child: Text(
                'Clear All History',
                style: TextStyles.font13BlueSemiBold,
              ),
            ),
          ],
        ),
        SizedBox(height: AppSpacing.s16),

        // Recent items list
        ...List.generate(recentSearches.length, (index) {
          final term = recentSearches[index];
          return Padding(
            padding: EdgeInsets.only(bottom: AppSpacing.s16),
            child: InkWell(
              onTap: () => onSelectSearch(term),
              borderRadius: AppRadius.border12,
              child: Row(
                children: [
                  Icon(
                    CupertinoIcons.time,
                    size: 18.r,
                    color: AppColors.subtleText,
                  ),
                  SizedBox(width: AppSpacing.s12),
                  Expanded(
                    child: Text(
                      term,
                      style: GoogleFonts.inter(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.subtleText,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => onRemoveSearch(index),
                    child: Padding(
                      padding: EdgeInsets.all(4.r),
                      child: Icon(
                        CupertinoIcons.xmark,
                        size: 14.r,
                        color: AppColors.subtleText,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

// ── Sub-widget: Search Results Content View ───────────────────────────────────

class _SearchResultsContent extends StatelessWidget {
  const _SearchResultsContent({
    required this.doctors,
    required this.selectedSpeciality,
    required this.onSpecialitySelected,
  });

  final List<DoctorModel> doctors;
  final String selectedSpeciality;
  final ValueChanged<String> onSpecialitySelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Speciality Filter Chips Horizontal List ───────────────────────
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Row(
            children: SearchMockData.specialityCategories.map((s) {
              final isSelected =
                  selectedSpeciality.toLowerCase() == s.toLowerCase();
              return Padding(
                padding: EdgeInsets.only(right: 8.w),
                child: AppSelectableChip(
                  label: s,
                  isSelected: isSelected,
                  onTap: () => onSpecialitySelected(s),
                ),
              );
            }).toList(),
          ),
        ),
        SizedBox(height: AppSpacing.s20),

        // ── Results Count Label ───────────────────────────────────────────
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Text(
            '${doctors.length} founds',
            style: GoogleFonts.inter(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        SizedBox(height: AppSpacing.s14),

        // ── Doctor Cards List ─────────────────────────────────────────────
        Expanded(
          child: doctors.isEmpty
              ? Center(
                  child: Text(
                    'No doctors found',
                    style: TextStyles.font14GrayRegular,
                  ),
                )
              : ListView.separated(
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.w,
                    vertical: 8.h,
                  ),
                  physics: const BouncingScrollPhysics(),
                  itemCount: doctors.length,
                  separatorBuilder: (_, __) => SizedBox(height: AppSpacing.s16),
                  itemBuilder: (context, index) {
                    return DoctorCard(doctor: doctors[index]);
                  },
                ),
        ),
      ],
    );
  }
}
