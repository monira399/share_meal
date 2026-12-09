import 'package:flutter/material.dart';
import 'package:share_meal/core/utils/responsive_helper.dart';
import 'package:share_meal/shared/widgets/responsive_content.dart';

import 'donor_reservation_requests_screen.dart';
import 'donor_posts_screen.dart';
import '../widgets/donor_home_header.dart';
import '../widgets/donor_welcome_banner.dart';
import '../widgets/donor_statistics_section.dart';
import '../widgets/donor_pending_request_card.dart';
import '../widgets/donor_active_post_card.dart';
import '../widgets/donor_recent_activity_card.dart';
import '../widgets/donor_section_header.dart';

class DonorHomeScreen extends StatelessWidget {
  const DonorHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = ResponsiveHelper.responsiveSpacing(
      context,
      mobile: 16,
      tablet: 24,
      desktop: 28,
    );

    double space(double m, double t, double d) =>
        ResponsiveHelper.responsiveSpacing(context, mobile: m, tablet: t, desktop: d);

    return SafeArea(
      child: SingleChildScrollView(
        child: ResponsiveContent(
          maxWidth: 850,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: space(20, 24, 28),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const DonorHomeHeader(),
                SizedBox(height: space(24, 28, 32)),
                const DonorWelcomeBanner(),
                SizedBox(height: space(28, 32, 36)),
                const DonorSectionHeader(title: 'Donation Statistics'),
                SizedBox(height: space(14, 18, 20)),
                const DonorStatisticsSection(),
                SizedBox(height: space(28, 32, 36)),
                DonorSectionHeader(title: 'Pending Requests', onSeeAll: () => _openRequests(context)),
                SizedBox(height: space(12, 14, 16)),
                DonorPendingRequestCard(onViewRequests: () => _openRequests(context)),
                SizedBox(height: space(28, 32, 36)),
                DonorSectionHeader(title: 'My Active Posts', onSeeAll: () => _openMyPosts(context)),
                SizedBox(height: space(12, 14, 16)),
                const DonorActivePostCard(),
                SizedBox(height: space(28, 32, 36)),
                const DonorSectionHeader(title: 'Recent Activity'),
                SizedBox(height: space(12, 14, 16)),
                const DonorRecentActivityCard(),
                SizedBox(height: space(20, 24, 28)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openMyPosts(BuildContext context) {
    Navigator.pushNamed(context, DonorPostsScreen.name);
  }

  void _openRequests(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const DonorReservationRequestsScreen()),
    );
  }
}