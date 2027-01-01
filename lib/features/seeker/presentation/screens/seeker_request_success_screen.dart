
import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../../../../shared/widgets/custom_button.dart';
import '../../../donor/presentation/widgets/donor_bottom_nav_bar.dart';
import '../../models/seeker_request_confirmation.dart';
import '../widget/request/seeker_request_success_content.dart';
import 'seeker_requests_screen.dart';

class SeekerRequestSuccessScreen extends StatelessWidget {
  const SeekerRequestSuccessScreen({
    super.key,
    required this.confirmation,
  });

  final SeekerRequestConfirmation confirmation;

  @override
  Widget build(BuildContext context) {
    final padding = ResponsiveHelper.responsiveValue(
      context,
      mobile: 20.0,
      tablet: 32.0,
      desktop: 40.0,
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const CustomAppBar(
        title: 'Request Confirmation',
        showBackButton: false,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Padding(
            padding: EdgeInsets.all(padding),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SeekerRequestSuccessContent(
                  confirmation: confirmation,
                ),
                const SizedBox(height: 32),

                CustomButton(
                  text: 'View My Requests',
                  icon: Icons.receipt_long_rounded,
                  backgroundColor: AppColors.highlightColor,
                  foregroundColor: AppColors.primaryColor,
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      SeekerRequestsScreen.name,
                          (route) => route.isFirst,
                    );
                  },
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
