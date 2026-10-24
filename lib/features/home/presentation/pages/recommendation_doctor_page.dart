import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/core/widgets/app_back_button.dart';
import 'package:doctorhub_app/core/widgets/app_search_bar.dart';
import 'package:doctorhub_app/features/home/data/home_mock_data.dart';
import 'package:doctorhub_app/features/home/data/models/doctor_model.dart';
import 'package:doctorhub_app/features/home/presentation/widgets/doctor_card.dart';
import 'package:doctorhub_app/features/home/presentation/widgets/sort_bottom_sheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Full-page Recommendation Doctor list with search, filter, and sort bottom sheet.
class RecommendationDoctorPage extends StatefulWidget {
  const RecommendationDoctorPage({super.key});

  @override
  State<RecommendationDoctorPage> createState() =>
      _RecommendationDoctorPageState();
}

class _RecommendationDoctorPageState extends State<RecommendationDoctorPage> {
  final TextEditingController _searchController = TextEditingController();

  final List<DoctorModel> _allDoctors = HomeMockData.doctors;
  late List<DoctorModel> _filtered;

  String _searchQuery = '';
  String _selectedSpeciality = 'All';
  int _selectedRating = 0;

  @override
  void initState() {
    super.initState();
    _filtered = List.from(_allDoctors);
  }

  void _applyFilters() {
    setState(() {
      _filtered = _allDoctors.where((doc) {
        final matchSearch =
            _searchQuery.isEmpty ||
            doc.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            doc.speciality.toLowerCase().contains(_searchQuery.toLowerCase());
        final matchSpeciality =
            _selectedSpeciality == 'All' ||
            doc.speciality == _selectedSpeciality;
        final matchRating =
            _selectedRating == 0 || doc.rating >= _selectedRating;
        return matchSearch && matchSpeciality && matchRating;
      }).toList();
    });
  }

  void _onSearchChanged(String value) {
    _searchQuery = value;
    _applyFilters();
  }

  void _openSortSheet() {
    SortBottomSheet.show(
      context: context,
      initialSpeciality: _selectedSpeciality,
      initialRating: _selectedRating,
      onApply: (selectedSpeciality, selectedRating) {
        _selectedSpeciality = selectedSpeciality;
        _selectedRating = selectedRating;
        _applyFilters();
      },
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBackgroundColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: AppBackButton(),
        ),
        title: Text(
          'Recommendation Doctor',
          style: TextStyles.font24BlackBold.copyWith(fontSize: 18.sp),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: Icon(
              CupertinoIcons.ellipsis,
              color: AppColors.textPrimary,
              size: 22.r,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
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
          Expanded(
            child: _filtered.isEmpty
                ? Center(
                    child: Text(
                      'No doctors found.',
                      style: TextStyles.font14GrayRegular,
                    ),
                  )
                : ListView.separated(
                    padding: EdgeInsets.symmetric(
                      horizontal: 24.w,
                      vertical: 8.h,
                    ),
                    itemCount: _filtered.length,
                    separatorBuilder: (_, __) =>
                        SizedBox(height: AppSpacing.s16),
                    itemBuilder: (context, index) {
                      return DoctorCard(doctor: _filtered[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
