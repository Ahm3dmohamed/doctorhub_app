import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/features/book_appointment/data/book_appointment_mock_data.dart';
import 'package:doctorhub_app/features/book_appointment/data/models/payment_method_model.dart';
import 'package:doctorhub_app/features/book_appointment/presentation/cubit/book_appointment_cubit.dart';
import 'package:doctorhub_app/features/book_appointment/presentation/cubit/book_appointment_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Step 2 content: Payment options selection (Credit Card, Bank Transfer, Paypal).
class PaymentStepContent extends StatelessWidget {
  final BookAppointmentState state;
  final BookAppointmentCubit cubit;

  const PaymentStepContent({
    super.key,
    required this.state,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    final selectedCategory = state.selectedPaymentCategory;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Payment Option',
            style: GoogleFonts.inter(
              fontSize: 15.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: AppSpacing.s16),

          // ── Credit Card Category Header + Cards List ───────────────────
          _buildCategoryHeader(
            category: PaymentCategory.creditCard,
            title: 'Credit Card',
            selectedCategory: selectedCategory,
          ),

          if (selectedCategory == PaymentCategory.creditCard) ...[
            SizedBox(height: AppSpacing.s10),
            Padding(
              padding: EdgeInsets.only(left: 12.w),
              child: Column(
                children: BookAppointmentMockData.creditCardOptions.map((card) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: 8.h),
                    child: _buildCreditCardOptionTile(card),
                  );
                }).toList(),
              ),
            ),
          ],

          SizedBox(height: AppSpacing.s16),

          // ── Bank Transfer Category ─────────────────────────────────────
          _buildCategoryHeader(
            category: PaymentCategory.bankTransfer,
            title: 'Bank Transfer',
            selectedCategory: selectedCategory,
          ),

          SizedBox(height: AppSpacing.s16),

          // ── Paypal Category ────────────────────────────────────────────
          _buildCategoryHeader(
            category: PaymentCategory.paypal,
            title: 'Paypal',
            selectedCategory: selectedCategory,
          ),

          SizedBox(height: AppSpacing.s24),
        ],
      ),
    );
  }

  Widget _buildCategoryHeader({
    required PaymentCategory category,
    required String title,
    required PaymentCategory selectedCategory,
  }) {
    final isSelected = category == selectedCategory;

    return GestureDetector(
      onTap: () {
        cubit.selectPaymentCategory(category);
        if (category == PaymentCategory.paypal) {
          cubit.selectPaymentMethod(BookAppointmentMockData.defaultPaypal);
        } else if (category == PaymentCategory.creditCard) {
          cubit.selectPaymentMethod(
              BookAppointmentMockData.creditCardOptions.first);
        }
      },
      child: Row(
        children: [
          Container(
            width: 20.r,
            height: 20.r,
            margin: EdgeInsets.only(right: 12.w),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected
                    ? AppColors.primaryColor
                    : AppColors.inputBorderColor,
                width: isSelected ? 6.r : 1.5.r,
              ),
            ),
          ),
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 14.sp,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCreditCardOptionTile(PaymentMethodModel card) {
    final isSelected = state.booking.paymentMethod.id == card.id;

    return GestureDetector(
      onTap: () => cubit.selectPaymentMethod(card),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: AppColors.inputFillColor,
          borderRadius: AppRadius.border16,
          border: Border.all(
            color: isSelected
                ? AppColors.primaryColor
                : AppColors.inputBorderColor,
          ),
        ),
        child: Row(
          children: [
            Icon(
              CupertinoIcons.creditcard_fill,
              color: isSelected
                  ? AppColors.primaryColor
                  : AppColors.subtleText,
              size: 20.r,
            ),
            SizedBox(width: AppSpacing.s12),
            Expanded(
              child: Text(
                card.title,
                style: GoogleFonts.inter(
                  fontSize: 13.sp,
                  fontWeight:
                      isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
