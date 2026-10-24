import 'package:doctorhub_app/core/di/injection_container.dart';
import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/features/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:doctorhub_app/features/my_appointment/presentation/pages/my_appointment_page.dart';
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
    const MyAppointmentPage(),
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
    String userName = 'Ahmed';
    if (sl.isRegistered<AuthSessionCubit>()) {
      final user = sl<AuthSessionCubit>().currentUser;
      if (user != null && user.firstName.isNotEmpty) {
        userName = user.firstName;
      }
    }

    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: AppSpacing.outerPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: AppSpacing.s8),

            HomeHeader(userName: userName),

            SizedBox(height: AppSpacing.s24),

            PromoBannerCard(onFindNearby: () {}),

            SizedBox(height: AppSpacing.s24),

            SectionHeader(
              title: 'Doctor Speciality',
              onSeeAll: () =>
                  Navigator.of(context).pushNamed(Routes.doctorSpeciality),
            ),
            SizedBox(height: AppSpacing.s16),
            const DoctorSpecialitySection(),

            SizedBox(height: AppSpacing.s24),

            SectionHeader(
              title: 'Recommendation Doctor',
              onSeeAll: () =>
                  Navigator.of(context).pushNamed(Routes.recommendationDoctor),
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
