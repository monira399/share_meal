
import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../../../../shared/widgets/custom_button.dart';
import '../../../donor/presentation/widgets/app_snack_bar.dart';
import '../widget/help_support/faq_item.dart';
import '../widget/help_support/support_contact_card.dart';

class SeekerHelpSupportScreen extends StatelessWidget {
  const SeekerHelpSupportScreen({super.key});

  static const String name = '/seeker-help-support';

  Future<void> _reportIssue(BuildContext context) async {
    final controller = TextEditingController();

    final issue = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Report an Issue'),
        content: TextField(
          controller: controller,
          maxLines: 4,
          decoration: const InputDecoration(
            hintText: 'Describe your problem...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          CustomButton(
            text: 'Submit',
            isExpanded: false,
            backgroundColor: AppColors.highlightColor,
            foregroundColor: AppColors.primaryColor,
            onPressed: () {
              Navigator.pop(dialogContext, controller.text.trim());
            },
          ),
        ],
      ),
    );

    controller.dispose();

    if (!context.mounted || issue == null) return;

    if (issue.isEmpty) {
      AppSnackBar.show(
        context,
        message: 'Please describe your issue.',
        type: SnackBarType.warning,
      );
      return;
    }

    AppSnackBar.show(
      context,
      message: 'Issue submitted successfully (Demo).',
      type: SnackBarType.success,
    );
  }

  void _showComingSoon(BuildContext context) {
    AppSnackBar.show(
      context,
      message: 'Support contact details will be available soon.',
      type: SnackBarType.info,
    );
  }

  @override
  Widget build(BuildContext context) {
    final padding = ResponsiveHelper.responsiveValue(
      context,
      mobile: 16.0,
      tablet: 28.0,
      desktop: 40.0,
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const CustomAppBar(
        title: 'Help & Support',
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 850),
          child: ListView(
            padding: EdgeInsets.all(padding),
            children: [
              _buildWelcomeSection(),
              const SizedBox(height: 28),
              _buildSectionTitle('Frequently Asked Questions'),
              const SizedBox(height: 12),
              ..._faqs,
              const SizedBox(height: 24),
              _buildSectionTitle('Contact Support'),
              const SizedBox(height: 12),
              SupportContactCard(
                icon: Icons.email_outlined,
                title: 'Email Support',
                subtitle: 'Get help through email',
                onTap: () => _showComingSoon(context),
              ),
              const SizedBox(height: 12),
              SupportContactCard(
                icon: Icons.phone_outlined,
                title: 'Call Support',
                subtitle: 'Talk to our support team',
                onTap: () => _showComingSoon(context),
              ),
              const SizedBox(height: 24),
              CustomButton(
                text: 'Report an Issue',
                icon: Icons.report_problem_outlined,
                backgroundColor: AppColors.highlightColor,
                foregroundColor: AppColors.primaryColor,
                onPressed: () => _reportIssue(context),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.support_agent_rounded,
            color: AppColors.highlightColor,
            size: 38,
          ),
          SizedBox(height: 14),
          Text(
            'How can we help you?',
            style: TextStyle(
              color: AppColors.whiteColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Find answers to common questions or contact our support team.',
            style: TextStyle(
              color: AppColors.whiteColor,
              fontSize: 13,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: AppColors.primaryColor,
        fontSize: 17,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  static const List<Widget> _faqs = [
    FaqItem(
      question: 'How can I request food?',
      answer:
      'Browse available food, open a food item, select your quantity and submit your request.',
    ),
    FaqItem(
      question: 'How can I track my food request?',
      answer:
      'Open the Requests tab to see your request status and details.',
    ),
    FaqItem(
      question: 'Can I cancel a food request?',
      answer:
      'You can cancel a request while its status is Pending, subject to the app rules.',
    ),
    FaqItem(
      question: 'How do I update my profile?',
      answer:
      'Go to your Profile section and choose Edit Profile to update your information.',
    ),
    FaqItem(
      question: 'Is ShareMeal free to use?',
      answer:
      'ShareMeal is designed to help people share surplus food and connect with those who need it.',
    ),
  ];
}
