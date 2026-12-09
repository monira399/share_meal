
import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../shared/widgets/responsive_content.dart';

class DonorImpactScreen extends StatelessWidget {
  const DonorImpactScreen({super.key});

  static const String name = '/donor_impact';

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = ResponsiveHelper.responsiveSpacing(
      context,
      mobile: 16,
      tablet: 24,
      desktop: 28,
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: const Text('My Impact', style: TextStyle(color: AppColors.highlightColor),),
        backgroundColor: AppColors.backgroundColor,
        foregroundColor: AppColors.primaryColor,
        elevation: 0,
      ),
      body: SafeArea(
        child: ResponsiveContent(
          maxWidth: 750,
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 12,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                const SizedBox(height: 24),

                _buildStatisticsSection(context),
                const SizedBox(height: 28),

                _buildMonthlyHistory(),
                const SizedBox(height: 28),

                _buildCommunityImpact(),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Header
  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Your Impact Matters!',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryColor,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Every meal you share makes a difference.',
          style: TextStyle(
            fontSize: 13,
            color: AppColors.secondaryTextColor,
          ),
        ),
      ],
    );
  }

  // Statistics Section
  Widget _buildStatisticsSection(BuildContext context) {
    final spacing = ResponsiveHelper.responsiveSpacing(
      context,
      mobile: 12,
      tablet: 16,
      desktop: 18,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Your Donation Statistics'),
        const SizedBox(height: 14),

        GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: spacing,
          mainAxisSpacing: spacing,
          childAspectRatio: 1.45,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: const [
            _StatCard(
              icon: Icons.volunteer_activism_outlined,
              title: 'Total Donations',
            ),
            _StatCard(
              icon: Icons.restaurant_outlined,
              title: 'Food Portions Donated',
            ),
            _StatCard(
              icon: Icons.check_circle_outline,
              title: 'Successful Pickups',
            ),
            _StatCard(
              icon: Icons.people_outline,
              title: 'People Helped',
            ),
          ],
        ),
      ],
    );
  }

  // Monthly Donation History
  Widget _buildMonthlyHistory() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Monthly Donation History'),
        const SizedBox(height: 14),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: AppColors.borderColor,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Donation Overview',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  Icon(
                    Icons.bar_chart_rounded,
                    color: AppColors.secondaryColor,
                  ),
                ],
              ),
              const SizedBox(height: 24),

              SizedBox(
                height: 155,
                child: CustomPaint(
                  size: const Size(double.infinity, 155),
                  painter: _DonationChartPainter(),
                ),
              ),

              const SizedBox(height: 16),

              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _MonthLabel('Jan'),
                  _MonthLabel('Feb'),
                  _MonthLabel('Mar'),
                  _MonthLabel('Apr'),
                  _MonthLabel('May'),
                  _MonthLabel('Jun'),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Community Impact
  Widget _buildCommunityImpact() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Community Impact'),
        const SizedBox(height: 14),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.primaryColor,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            children: [
              Container(
                height: 54,
                width: 54,
                decoration: BoxDecoration(
                  color: AppColors.highlightColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.favorite,
                  color: AppColors.primaryColor,
                  size: 29,
                ),
              ),
              const SizedBox(height: 14),

              const Text(
                'Together, We Can Make a Difference',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),

              const Text(
                'Your donations help reduce food waste and '
                    'support people in need. Keep sharing kindness!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.6,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 18),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 14,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.eco_outlined,
                      color: AppColors.highlightColor,
                      size: 19,
                    ),
                    SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'Small Acts, Big Impact!',
                        style: TextStyle(
                          color: AppColors.highlightColor,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: AppColors.primaryColor,
      ),
    );
  }
}

// Statistics Card
class _StatCard extends StatelessWidget {
  final IconData icon;
  final String title;

  const _StatCard({
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.borderColor,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            height: 38,
            width: 38,
            decoration: BoxDecoration(
              color: AppColors.highlightColor.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(
              icon,
              color: AppColors.primaryColor,
              size: 21,
            ),
          ),

          const Text(
            '—',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: AppColors.primaryColor,
            ),
          ),

          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: AppColors.secondaryTextColor,
            ),
          ),
        ],
      ),
    );
  }
}

// Month Label
class _MonthLabel extends StatelessWidget {
  final String month;

  const _MonthLabel(this.month);

  @override
  Widget build(BuildContext context) {
    return Text(
      month,
      style: const TextStyle(
        fontSize: 11,
        color: AppColors.secondaryTextColor,
      ),
    );
  }
}

// Donation Chart Painter
class _DonationChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = AppColors.borderColor
      ..strokeWidth = 1;

    final barPaint = Paint()
      ..color = AppColors.highlightColor
      ..style = PaintingStyle.fill;

    final values = [0.35, 0.55, 0.42, 0.75, 0.60, 0.90];

    for (int i = 0; i < 4; i++) {
      final y = i * size.height / 3;

      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        gridPaint,
      );
    }

    final barWidth = size.width / 12;
    final gap = size.width / 12;

    for (int i = 0; i < values.length; i++) {
      final barHeight = size.height * values[i];

      final left = i * (barWidth + gap) + gap / 2;
      final top = size.height - barHeight;

      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(
          left,
          top,
          barWidth,
          barHeight,
        ),
        const Radius.circular(6),
      );

      canvas.drawRRect(rect, barPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _DonationChartPainter oldDelegate) {
    return false;
  }
}
