import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/features/book_appointment/presentation/pages/book_appointment_page.dart';
import 'package:doctorhub_app/features/home/presentation/cubit/home_cubit.dart';
import 'package:doctorhub_app/features/home/presentation/widgets/doctor_speciality_section.dart';
import 'package:doctorhub_app/features/home/presentation/widgets/home_bottom_nav_bar.dart';
import 'package:doctorhub_app/features/home/presentation/widgets/home_header.dart';
import 'package:doctorhub_app/features/home/presentation/widgets/promo_banner_card.dart';
import 'package:doctorhub_app/features/home/presentation/widgets/recommendation_doctor_section.dart';
import 'package:doctorhub_app/features/home/presentation/widgets/section_header.dart';
import 'package:doctorhub_app/features/inbox/presentation/pages/inbox_page.dart';
import 'package:doctorhub_app/features/profile/presenation/pages/profile_page.dart';
import 'package:doctorhub_app/features/search/presentation/pages/search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Main Homepage screen hosting bottom navigation shell across 5 feature tabs:
/// - Tab 0: Home Body
/// - Tab 1: InboxPage
/// - Tab 2: SearchPage
/// - Tab 3: BookAppointmentPage
/// - Tab 4: ProfilePage
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentTabIndex = 0;

  final List<Widget> _pages = [
    const _HomeBodyContent(),
    const InboxPage(),
    const SearchPage(),
    const BookAppointmentPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HomeCubit>(
      create: (_) => HomeCubit(),
      child: Scaffold(
        backgroundColor: AppColors.scaffoldBackgroundColor,
        body: IndexedStack(index: _currentTabIndex, children: _pages),
        bottomNavigationBar: HomeBottomNavBar(
          selectedIndex: _currentTabIndex,
          onTabSelected: (index) {
            setState(() => _currentTabIndex = index);
          },
        ),
      ),
    );
  }
}

class _HomeBodyContent extends StatelessWidget {
  const _HomeBodyContent();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: AppSpacing.outerPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: AppSpacing.s8),

            // ── Top Header ───────────────────────────────────────────────
            const HomeHeader(userName: 'Ahmed'),

            SizedBox(height: AppSpacing.s24),

            // ── Promo Banner ─────────────────────────────────────────────
            PromoBannerCard(onFindNearby: () {}),

            SizedBox(height: AppSpacing.s24),

            // ── Doctor Speciality Section ────────────────────────────────
            SectionHeader(
              title: 'Doctor Speciality',
              onSeeAll: () => Navigator.of(context)
                  .pushNamed(Routes.doctorSpeciality),
            ),
            SizedBox(height: AppSpacing.s16),
            const DoctorSpecialitySection(),

            SizedBox(height: AppSpacing.s24),

            // ── Recommendation Doctor Section ────────────────────────────
            SectionHeader(
              title: 'Recommendation Doctor',
              onSeeAll: () => Navigator.of(context)
                  .pushNamed(Routes.recommendationDoctor),
            ),
            SizedBox(height: AppSpacing.s16),
            const RecommendationDoctorSection(),

            SizedBox(height: AppSpacing.s16),
          ],
        ),
      ),
    );
  }
}
